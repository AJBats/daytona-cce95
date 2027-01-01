//! Checking the player's discs and building ours from them.

use std::collections::BTreeMap;
use std::fs;
use std::path::{Path, PathBuf};

use serde::Serialize;
use sha1::{Digest, Sha1};

use crate::arcade;
use crate::cdrom::{self, SECTOR, USER};
use crate::disc::{self, Bin};
use crate::log;
use crate::patch::{self, Game, Header, Layout, Track01Changes};

#[derive(Serialize, Clone)]
pub struct Progress {
    /// what's being done now
    pub stage: String,
    /// a detail of it, if any
    pub detail: String,
    /// of the whole build
    pub fraction: f64,
    /// a line for the log, when a step finishes
    pub log: Option<String>,
}

#[derive(Serialize)]
pub struct Report {
    /// "cce", "dusa" or "arcade"
    pub game: String,
    pub name: String,
    pub path: String,
}

#[derive(Serialize)]
pub struct Done {
    pub cue: String,
    pub dir: String,
}

pub const OUT_NAME: &str = "Daytona USA Ultimate";

/// The player's choices of the disc's options (docs/options.md), by option: a value's id.
/// An option left out takes its default.
pub type Choices = BTreeMap<String, String>;

/// What the choices make of the default disc: the layout, the data track's changes, and
/// the choices that differ from the defaults (for the log).
struct Chosen<'a> {
    layout: Vec<Layout>,
    changes: Vec<&'a Track01Changes>,
    differ: Vec<String>,
}

fn choose(h: &'static Header, choices: &Choices) -> Result<Chosen<'static>, String> {
    for id in choices.keys() {
        if !h.options.iter().any(|o| &o.id == id) {
            return Err(format!("This builder has no option \"{id}\"."));
        }
    }
    let mut chosen = Chosen { layout: h.layout.clone(), changes: Vec::new(), differ: Vec::new() };
    for o in &h.options {
        let want = choices.get(&o.id).unwrap_or(&o.default);
        let v = o.values.iter().find(|v| &v.id == want).ok_or_else(|| {
            let ids: Vec<&str> = o.values.iter().map(|v| v.id.as_str()).collect();
            format!("The option \"{}\" is one of {}, not \"{want}\".", o.id, ids.join(", "))
        })?;
        if *want == o.default {
            continue;
        }
        for l in &v.layout {
            match chosen.layout.iter_mut().find(|e| e.track == l.track) {
                Some(e) => *e = l.clone(),
                None => return Err("The patch's options name a track the disc doesn't have. Please report this.".into()),
            }
        }
        if let Some(t) = &v.track01 {
            chosen.changes.push(t);
        }
        chosen.differ.push(format!("{}={want}", o.id));
    }
    Ok(chosen)
}

/// The command line's `--option <id>=<value>` pairs, and `--arcade <ROM>`, if it's there.
pub fn parse_options(args: &[String]) -> Result<(Choices, Option<PathBuf>), String> {
    let mut choices = Choices::new();
    let mut rom = None;
    let mut it = args.iter();
    while let Some(a) = it.next() {
        let pair = match a.as_str() {
            "--arcade" => {
                rom = Some(PathBuf::from(it.next().ok_or("--arcade needs the arcade ROM's .zip or folder")?));
                continue;
            }
            "--option" => it.next().ok_or("--option needs <id>=<value>")?,
            _ => return Err(format!("Unknown argument {a}: give options as --option <id>=<value>, and the arcade ROM as --arcade <zip>.")),
        };
        let (id, value) = pair.split_once('=').ok_or_else(|| format!("--option {pair}: give it as <id>=<value>."))?;
        choices.insert(id.to_string(), value.to_string());
    }
    Ok((choices, rom))
}

/// The choices as the log says them: each option's value, the defaults marked.
fn choices_line(h: &Header, choices: &Choices) -> String {
    let parts: Vec<String> = h
        .options
        .iter()
        .map(|o| {
            let v = choices.get(&o.id).unwrap_or(&o.default);
            if *v == o.default { format!("{}={v} (default)", o.id) } else { format!("{}={v}", o.id) }
        })
        .collect();
    if parts.is_empty() { "none".into() } else { parts.join(", ") }
}

/// The builder's own folder, if files can go there: not if it can't be written,
/// or is in the temporary folder (opened straight out of a zip, Windows unpacks
/// the builder there and clears it later).
pub(crate) fn builder_dir() -> Option<PathBuf> {
    let exe = std::env::current_exe().ok()?;
    let dir = exe.parent()?;
    if let Ok(tmp) = std::env::temp_dir().canonicalize() {
        if dir.canonicalize().map(|d| d.starts_with(&tmp)).unwrap_or(false) {
            return None;
        }
    }
    let probe = dir.join(".daytona-ultimate-write-test");
    fs::write(&probe, b"").ok()?;
    let _ = fs::remove_file(&probe);
    Some(dir.to_path_buf())
}

/// Where the disc goes unasked: a folder of its own beside the builder.
pub fn default_out_dir() -> Option<String> {
    Some(builder_dir()?.join(OUT_NAME).display().to_string())
}

fn sha1_hex(data: &[u8]) -> String {
    Sha1::digest(data).iter().map(|b| format!("{b:02x}")).collect()
}

fn mb(n: u64) -> String {
    format!("{:.1} MB", n as f64 / 1_000_000.0)
}

struct Disc<'a> {
    key: &'static str,
    game: &'a Game,
    tracks: BTreeMap<u32, Bin>,
}

/// What to do about a disc whose tracks aren't the retail disc's, exactly.
const RIP_HINT: &str = "It needs an exact rip of the retail disc: rip it with a tool that corrects \
                        your drive's read offset, such as redumper. A scratched disc can also do this.";

/// Daytona USA as this takes it, from the dumps' names: "Daytona USA (USA, Europe or Japan)".
fn dusa_wanted(h: &Header) -> String {
    let mut regions: Vec<&str> = Vec::new();
    for g in &h.dusa {
        if let Some(r) = g.name.split(" (").nth(1).map(|r| r.trim_end_matches(')')) {
            if !regions.contains(&r) {
                regions.push(r);
            }
        }
    }
    let first = &h.dusa[0].name;
    match regions.split_last() {
        Some((last, rest)) if !rest.is_empty() => {
            format!("{} ({} or {last})", first.split(" (").next().unwrap(), rest.join(", "))
        }
        _ => first.clone(),
    }
}

/// The disc at path: which game it is (for Daytona USA, which dump), and its track
/// files. verbose writes down what was found in the log, as a disc is checked; a
/// build's discs were checked before.
fn open(path: &Path, verbose: bool) -> Result<Disc<'static>, String> {
    let h = patch::header();
    let bins = disc::bins(path, verbose)?;
    if verbose {
        let mut s = format!("  {} track file{}:", bins.len(), if bins.len() == 1 { "" } else { "s" });
        for b in &bins {
            s.push_str(&format!("\n    {}  {} bytes", b.name, b.size));
        }
        log::line(&s);
        log::line(&match disc::saturn_id(&bins) {
            Some((title, product)) => format!("  Its data track says: {title} ({product})"),
            None => "  No Saturn data track among them".into(),
        });
    }
    if bins.is_empty() {
        let roms: Vec<&str> = patch::header().arcade.roms.iter().map(|r| r.name.as_str()).collect();
        return Err(format!("There are no .bin track files there, nor the arcade's {}.", roms.join(" and ")));
    }
    // every game or dump whose tracks are all there by size; else the nearest, to say what's missing
    let mut found = Vec::new();
    let mut near: Option<(&Game, Vec<u32>)> = None;
    for (key, game) in std::iter::once(("cce", &h.cce)).chain(h.dusa.iter().map(|g| ("dusa", g))) {
        let first = game.track(1).unwrap().size;
        if !bins.iter().any(|b| b.size == first) {
            continue;
        }
        let tracks = disc::match_tracks(&bins, game);
        let missing: Vec<u32> = game.numbers().into_iter().filter(|n| !tracks.contains_key(n)).collect();
        if verbose {
            let list: Vec<String> = missing.iter().map(|n| format!("{n:02}")).collect();
            log::line(&match list.is_empty() {
                true => format!("  By size, every track of {} we need is there", game.name),
                false => format!("  By size, {}, but track {} missing or another size", game.name, list.join(", ")),
            });
        }
        if missing.is_empty() {
            found.push(Disc { key, game, tracks });
        } else if near.as_ref().map_or(true, |(_, m)| missing.len() < m.len()) {
            near = Some((game, missing));
        }
    }
    if found.len() > 1 {
        // dumps whose tracks are the same sizes, told apart by SHA-1: the one with fewest tracks wrong
        let mut sums: BTreeMap<String, String> = BTreeMap::new();
        let mut wrong = Vec::new();
        for d in &found {
            let mut n = 0;
            for (t, bin) in &d.tracks {
                if !sums.contains_key(&bin.name) {
                    sums.insert(bin.name.clone(), sha1_hex(&bin.read()?));
                }
                if sums[&bin.name] != d.game.track(*t).unwrap().sha1 {
                    n += 1;
                }
            }
            if verbose {
                log::line(&format!("  {} of {}'s tracks have other SHA-1s", n, d.game.name));
            }
            wrong.push(n);
        }
        let best = *wrong.iter().min().unwrap();
        let tied: Vec<&str> = found.iter().zip(&wrong).filter(|(_, &n)| n == best).map(|(d, _)| d.game.name.as_str()).collect();
        if tied.len() > 1 {
            return Err(format!(
                "This looks like {}, but its tracks don't match {} (their SHA-1s differ). {RIP_HINT}",
                tied.join(" or "),
                if tied.len() == 2 { "either" } else { "any of them" },
            ));
        }
        return Ok(found.swap_remove(wrong.iter().position(|&n| n == best).unwrap()));
    }
    if let Some(d) = found.pop() {
        return Ok(d);
    }
    if let Some((game, missing)) = near {
        let missing: Vec<String> = missing.iter().map(|n| format!("{n:02}")).collect();
        return Err(format!(
            "This looks like {}, but track{} {} {} missing or not the size {} should be.",
            game.name,
            if missing.len() > 1 { "s" } else { "" },
            missing.join(", "),
            if missing.len() > 1 { "are" } else { "is" },
            if missing.len() > 1 { "they" } else { "it" },
        ));
    }
    let known = |product: &str| std::iter::once(&h.cce).chain(&h.dusa).any(|g| g.product == product);
    Err(match disc::saturn_id(&bins) {
        Some((title, product)) if known(&product) => format!(
            "That's {title} ({product}), but its tracks aren't the sizes this knows. {RIP_HINT}"
        ),
        Some((title, product)) => format!(
            "That's {title} ({product}). This needs {} and {} ({}).",
            dusa_wanted(h),
            h.cce.name,
            h.cce.product
        ),
        None => format!("That isn't a Saturn disc this can use. It needs {} and {}.", dusa_wanted(h), h.cce.name),
    })
}

/// Read a track and check it's the one the patch was made from. A track that
/// isn't goes in the log with both SHA-1s.
fn checked(d: &Disc, n: u32) -> Result<Vec<u8>, String> {
    let bin = &d.tracks[&n];
    let data = bin.read()?;
    let want = d.game.track(n).unwrap();
    let sha = sha1_hex(&data);
    if sha != want.sha1 {
        log::line(&format!("  Track {n:02} ({}): SHA-1 {sha} ✗, {} has {}", bin.name, d.game.name, want.sha1));
        return Err(format!(
            "Track {n:02} of your {} isn't the one this was made for (its SHA-1 differs). {RIP_HINT}",
            d.game.name
        ));
    }
    Ok(data)
}

/// Which game the disc at path is, its data track checked (and for Daytona USA,
/// every track we take). The log gets what was found and the answer.
pub fn inspect(path: &Path) -> Result<Report, String> {
    log::line(&format!("Checking {}", path.display()));
    let r = inspect_disc(path);
    log::line(&match &r {
        Ok(rep) => format!("  → {}: accepted", rep.name),
        Err(e) => format!("  → refused: {e}"),
    });
    r
}

/// What the arcade ROM is called, to the player.
const ARCADE: &str = "the arcade's Daytona USA";

/// The arcade's voice recordings at path, or what's wrong with it.
fn arcade_rom(path: &Path) -> Result<Vec<u8>, String> {
    let a = &patch::header().arcade;
    arcade::find(a, path)?.ok_or_else(|| {
        let names: Vec<&str> = a.roms.iter().map(|r| r.name.as_str()).collect();
        format!("That isn't a ROM of {ARCADE} this can use. It needs the one with {}.", names.join(" and "))
    })
}

fn inspect_disc(path: &Path) -> Result<Report, String> {
    // a cue sheet or a track is a disc; anything else may be the arcade's ROM
    let kind = path.extension().map(|e| e.to_string_lossy().to_lowercase()).unwrap_or_default();
    if kind != "cue" && kind != "bin" {
        match arcade::find(&patch::header().arcade, path) {
            Ok(Some(_)) => return Ok(Report { game: "arcade".into(), name: ARCADE.into(), path: path.display().to_string() }),
            Ok(None) if kind != "zip" && !path.is_dir() => return Err(arcade_rom(path).unwrap_err()),
            _ => {}
        }
    }
    let d = open(path, true)?;
    let numbers = if d.key == "dusa" { d.game.numbers() } else { vec![1] };
    // every track checked, so the log shows all that differ; the first is the answer
    let mut first = None;
    for n in numbers {
        match checked(&d, n) {
            Ok(_) => log::line(&format!("  Track {n:02} ({}): SHA-1 {} ✓", d.tracks[&n].name, &d.game.track(n).unwrap().sha1[..8])),
            Err(e) => {
                first.get_or_insert(e);
            }
        }
    }
    if let Some(e) = first {
        return Err(e);
    }
    Ok(Report { game: d.key.into(), name: d.game.name.clone(), path: path.display().to_string() })
}

/// Build our disc into out_dir from the two discs, given either way round, with the
/// options chosen, and the arcade's own coach lines if its ROM is given; -> the cue sheet's path. The log gets each step and the answer.
pub fn build(
    cce_path: &Path,
    dusa_path: &Path,
    rom_path: Option<&Path>,
    out_dir: &Path,
    choices: &Choices,
    progress: impl FnMut(Progress),
) -> Result<Done, String> {
    log::line(&format!("Building into {}", out_dir.display()));
    log::line(&format!("  from {}", cce_path.display()));
    log::line(&format!("  and {}", dusa_path.display()));
    log::line(&format!("  options: {}", choices_line(patch::header(), choices)));
    log::line(&match rom_path {
        Some(p) => format!("  arcade ROM: {}", p.display()),
        None => "  arcade ROM: none".into(),
    });
    let r = build_disc(cce_path, dusa_path, rom_path, out_dir, choices, progress);
    log::line(&match &r {
        Ok(d) => format!("  → built: {}", d.cue),
        Err(e) => format!("  → failed: {e}"),
    });
    r
}

fn build_disc(
    cce_path: &Path,
    dusa_path: &Path,
    rom_path: Option<&Path>,
    out_dir: &Path,
    choices: &Choices,
    mut progress: impl FnMut(Progress),
) -> Result<Done, String> {
    let h = patch::header();
    let chosen = choose(h, choices)?;
    let (cce, dusa) = match (open(cce_path, false)?, open(dusa_path, false)?) {
        (a, b) if a.key == "cce" && b.key == "dusa" => (a, b),
        (a, b) if a.key == "dusa" && b.key == "cce" => (b, a),
        _ => return Err("Those are the same game twice: one of each disc, please.".into()),
    };
    // before the long work, so that a wrong ROM is known at once
    let rom = rom_path.map(arcade_rom).transpose()?;
    let disc_of = |k: &str| if k == "cce" { &cce } else { &dusa };

    // work, in bytes: every track read, track 01 rebuilt and checked
    let out01 = (h.track01.sectors * SECTOR) as u64;
    let reads: u64 = chosen.layout.iter().filter_map(|l| l.src.map(|s| disc_of(&l.from).game.track(s).unwrap().size)).sum::<u64>()
        + cce.game.track(1).unwrap().size
        + dusa.game.track(1).unwrap().size;
    let total = (reads + 3 * out01) as f64;
    let mut done = 0u64;
    let mut say = |stage: &str, detail: String, done: u64, line: Option<String>| {
        if let Some(l) = &line {
            log::line(&format!("  {l}"));
        }
        progress(Progress { stage: stage.into(), detail, fraction: (done as f64 / total).min(1.0), log: line });
    };

    // the data tracks: checked, then the patch's sectors made from them
    say("Checking Circuit Edition", format!("track 01 · {}", mb(cce.game.track(1).unwrap().size)), done, None);
    let base = checked(&cce, 1)?;
    done += base.len() as u64;
    say("Checking Circuit Edition", "track 01".into(), done, Some(format!("CCE track 01 · SHA-1 {} ✓", &cce.game.track(1).unwrap().sha1[..8])));
    say("Checking Daytona USA", format!("track 01 · {}", mb(dusa.game.track(1).unwrap().size)), done, None);
    let dusa1 = checked(&dusa, 1)?;
    done += dusa1.len() as u64;
    say("Checking Daytona USA", "track 01".into(), done, Some(format!("DUSA track 01 · SHA-1 {} ✓", &dusa.game.track(1).unwrap().sha1[..8])));

    // the copy list reads DUSA (USA)'s data-track bytes: another dump's are laid out like them
    let mut source = cdrom::user_data(&base);
    let mut dusa_user = cdrom::user_data(&dusa1);
    drop(dusa1);
    if let Some(f) = &dusa.game.fixup {
        let bytes = patch::fixup(f, &dusa_user)?;
        let sha = sha1_hex(&bytes);
        if sha != h.dusa_ranges.sha1 {
            return Err(format!(
                "What we need from your {} came out wrong (its SHA-1 differs from ours). Please report this.",
                dusa.game.name
            ));
        }
        dusa_user = patch::place_ranges(&bytes);
        say("Checking Daytona USA", "track 01".into(), done, Some(format!("DUSA track 01 · laid out like the USA disc · SHA-1 {} ✓", &sha[..8])));
    }
    source.extend(dusa_user);
    let data = patch::rebuild_data(&source, |f| {
        say("Unpacking the patch", format!("{} of {}", mb((f * h.track01.data as f64) as u64), mb(h.track01.data as u64)), done + (f * out01 as f64) as u64, None)
    })?;
    drop(source);
    done += out01;
    let sectors: Vec<usize> = h.track01.dirty.iter().flat_map(|[s, n]| *s..*s + *n).collect();
    say("Unpacking the patch", String::new(), done, Some(format!("Patch unpacked · {} of data for {} sectors", mb(data.len() as u64), sectors.len())));

    let mut track = base;
    track.resize(out01 as usize, 0);
    for (k, &lba) in sectors.iter().enumerate() {
        cdrom::mode1_sector(lba, &data[k * USER..(k + 1) * USER], &mut track[lba * SECTOR..(lba + 1) * SECTOR]);
        if k % 64 == 0 || k + 1 == sectors.len() {
            let f = (k + 1) as f64 / sectors.len() as f64;
            say("Rebuilding track 01", format!("sector {} of {} · EDC/ECC", lba, h.track01.sectors), done + (f * out01 as f64) as u64, None);
        }
    }
    done += out01;
    say("Rebuilding track 01", String::new(), done, Some(format!("Track 01 · {} sectors rebuilt, EDC/ECC written", sectors.len())));
    let mut sha = sha1_hex(&track);
    if sha != h.track01.sha1 {
        return Err("Track 01 came out wrong (its SHA-1 differs from ours). Please report this.".into());
    }

    // the options chosen: their bytes in the sectors they change, each sector's EDC/ECC again
    for t in &chosen.changes {
        for (lba, runs) in &t.changes {
            let at = lba * SECTOR;
            let sector = track.get(at..at + SECTOR).ok_or("The patch's options run past track 01. Please report this.")?;
            let mut user = sector[cdrom::HDR..cdrom::HDR + USER].to_vec();
            for (off, hex) in runs {
                let bytes = (0..hex.len())
                    .step_by(2)
                    .map(|i| u8::from_str_radix(&hex[i..i + 2], 16))
                    .collect::<Result<Vec<u8>, _>>()
                    .map_err(|_| "The patch's options are damaged. Please report this.")?;
                user.get_mut(*off..off + bytes.len()).ok_or("The patch's options are damaged. Please report this.")?.copy_from_slice(&bytes);
            }
            cdrom::mode1_sector(*lba, &user, &mut track[at..at + SECTOR]);
        }
    }
    if !chosen.changes.is_empty() {
        sha = sha1_hex(&track);
        let n: usize = chosen.changes.iter().map(|t| t.changes.len()).sum();
        let line = format!("Track 01 · options {} · {n} sectors changed", chosen.differ.join(", "));
        // only one option off its default has its own SHA-1 to check
        if let [t] = chosen.changes[..] {
            if sha != t.sha1 {
                return Err("Track 01 came out wrong for the options chosen (its SHA-1 differs from ours). Please report this.".into());
            }
            say("Rebuilding track 01", String::new(), done, Some(format!("{line}, SHA-1 {} ✓", &sha[..8])));
        } else {
            say("Rebuilding track 01", String::new(), done, Some(line));
        }
    }

    // the arcade's lines: their files, blank till now, and the byte that says they're there
    if let Some(rom) = rom {
        let a = &h.arcade;
        let mut put = |lba: usize, off: usize, bytes: &[u8]| -> Result<(), String> {
            let sector = track.get_mut(lba * SECTOR..(lba + 1) * SECTOR).ok_or("The patch's arcade lines run past track 01. Please report this.")?;
            let mut user = sector[cdrom::HDR..cdrom::HDR + USER].to_vec();
            user[off..off + bytes.len()].copy_from_slice(bytes);
            cdrom::mode1_sector(lba, &user, sector);
            Ok(())
        };
        for file in &a.files {
            for (k, part) in arcade::build(a, &rom, file)?.chunks(USER).enumerate() {
                put(file.lba + k, 0, part)?;
            }
        }
        let (lba, off, value) = a.flag;
        put(lba, off, &[value])?;
        sha = sha1_hex(&track);
        say("Rebuilding track 01", String::new(), done, Some(format!("Track 01 · {} of the arcade's coach lines added, from your ROM ✓", a.lines.len())));
    }

    fs::create_dir_all(out_dir).map_err(|e| format!("Can't make {}: {e}", out_dir.display()))?;
    let file = |n: u32| format!("{OUT_NAME} (Track {n:02}).bin");
    let write = |n: u32, data: &[u8]| {
        let p = out_dir.join(file(n));
        fs::write(&p, data).map_err(|e| format!("Can't write {}: {e}", p.display()))
    };
    write(1, &track)?;
    done += out01;
    say("Writing track 01", String::new(), done, Some(format!("Track 01 · SHA-1 {} ✓ matches", &sha[..8])));
    drop(track);

    // the audio tracks, copied and checked
    for l in &chosen.layout {
        let Some(src) = l.src else { continue };
        let d = disc_of(&l.from);
        let what = if l.from == "cce" { "Circuit Edition".to_string() } else { "Daytona USA".to_string() };
        let size = d.game.track(src).unwrap().size;
        say(&format!("Copying track {:02}", l.track), format!("from {what} track {src:02} · {}", mb(size)), done, None);
        let data = checked(d, src)?;
        write(l.track, &data)?;
        done += size;
        say(
            &format!("Copying track {:02}", l.track),
            String::new(),
            done,
            Some(format!("Track {:02} ← {} {src:02} · SHA-1 {} ✓", l.track, if l.from == "cce" { "CCE" } else { "DUSA" }, &d.game.track(src).unwrap().sha1[..8])),
        );
    }

    // each audio track keeps the INDEX lines of the disc it came from: the pregaps differ
    // between Daytona USA's dumps
    let mut cue = h.cue.clone();
    for l in &chosen.layout {
        if let Some(src) = l.src {
            let lines = disc_of(&l.from)
                .game
                .index
                .get(&src.to_string())
                .ok_or("The patch has no cue lines for that disc. Please report this.")?;
            let lines: Vec<String> = lines.iter().map(|x| format!("    {x}")).collect();
            cue = cue.replace(&format!("@{:02}:INDEX@", l.track), &lines.join("\n"));
        }
        cue = cue.replace(&format!("@{:02}@", l.track), &file(l.track));
    }
    if cue.contains('@') {
        return Err("The cue sheet came out wrong. Please report this.".into());
    }
    let cue_path = out_dir.join(format!("{OUT_NAME}.cue"));
    fs::write(&cue_path, cue.replace("\r\n", "\n").replace('\n', "\r\n")).map_err(|e| format!("Can't write {}: {e}", cue_path.display()))?;
    say("Done", String::new(), total as u64, Some(format!("{OUT_NAME}.cue written")));
    Ok(Done { cue: cue_path.display().to_string(), dir: out_dir.display().to_string() })
}
