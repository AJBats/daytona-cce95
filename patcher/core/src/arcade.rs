//! The coach's lines that only the arcade's Daytona USA has, from the player's own ROM, if they give one. The patch has no
//! recording: it says where the lines are in the ROM and how to make them sound as the Saturn's coach does
//! (tools/arcade_voices.py, which does the same and describes the files).

use std::path::Path;

use serde::Deserialize;
use sha1::{Digest, Sha1};

use crate::disc::{self, Bin};

const TAPS: usize = 96;
const PHASES: usize = 64;
const ENTRIES: usize = 32;
const BLOCK: usize = 48;

#[derive(Deserialize)]
pub struct Rom {
    pub name: String,
    pub size: u64,
    pub sha1: String,
}

#[derive(Deserialize)]
pub struct Line {
    pub id: usize,
    /// its place in the ROM's files, one after the other
    pub at: usize,
    pub length: usize,
    pub gain: i64,
}

/// A file of our disc, blank without the ROM.
#[derive(Deserialize)]
pub struct VoiceFile {
    pub name: String,
    pub lines: Vec<usize>,
    pub size: usize,
    pub sha1: String,
    /// the file's first sector
    pub lba: usize,
}

#[derive(Deserialize)]
pub struct Arcade {
    pub roms: Vec<Rom>,
    pub step: usize,
    pub filter: Vec<i64>,
    pub lines: Vec<Line>,
    pub files: Vec<VoiceFile>,
    /// the byte that tells the game they're there: (sector, offset in its 2048 data bytes, value)
    pub flag: (usize, usize, u8),
}

fn sha1_hex(data: &[u8]) -> String {
    Sha1::digest(data).iter().map(|b| format!("{b:02x}")).collect()
}

/// The ROM's files that have the voices, one after the other, if path has them all: a zip, a folder, or a file beside them.
/// They're known by what's in them, so other names are fine.
pub fn find(a: &Arcade, path: &Path) -> Result<Option<Vec<u8>>, String> {
    let sizes: Vec<u64> = a.roms.iter().map(|r| r.size).collect();
    let files: Vec<Bin> = disc::files_of_size(path, &sizes)?;
    let mut found: Vec<Option<Vec<u8>>> = a.roms.iter().map(|_| None).collect();
    for f in files {
        let data = f.read()?;
        let sha = sha1_hex(&data);
        if let Some(i) = a.roms.iter().position(|r| r.sha1 == sha) {
            found[i] = Some(data);
        }
    }
    Ok(found.into_iter().collect::<Option<Vec<_>>>().map(|v| v.concat()))
}

/// The ROM's 8-bit samples at the Saturn's rate, in whole numbers, as the tool has it.
fn resample(a: &Arcade, data: &[u8], gain: i64) -> Vec<i32> {
    let mut s = vec![0i64; TAPS / 2];
    s.extend(data.iter().map(|&b| b as i8 as i64));
    s.resize(s.len() + TAPS, 0);
    (0..(data.len() << 16) / a.step)
        .map(|n| {
            let at = n * a.step;
            let h = (at >> 10 & (PHASES - 1)) * TAPS;
            let v: i64 = s[at >> 16..][..TAPS].iter().zip(&a.filter[h..h + TAPS]).map(|(x, t)| x * t).sum();
            ((v * gain + (1 << 25)) >> 26).clamp(-128, 127) as i32
        })
        .collect()
}

/// Blocks of 48 samples in 34 bytes: the best step size for each.
fn pack(mut samples: Vec<i32>, out: &mut Vec<u8>) {
    samples.resize(samples.len().div_ceil(BLOCK) * BLOCK, 0);
    let mut was = 0;
    for block in samples.chunks(BLOCK) {
        let mut best: Option<(i64, u32, Vec<i32>, i32)> = None;
        'sizes: for shift in 0..9u32 {
            let (mut p, mut wrong, mut steps) = (was, 0i64, Vec::with_capacity(BLOCK));
            for v in block {
                let v = v << 4;
                let before = (p * 14) >> 4;
                let mut n = ((v - before + ((1 << shift) >> 1)) >> shift).clamp(-16, 15);
                while before + (n << shift) > 2047 {
                    n -= 1;
                }
                while before + (n << shift) < -2048 {
                    n += 1;
                }
                if !(-16..=15).contains(&n) {
                    continue 'sizes;
                }
                p = before + (n << shift);
                wrong += ((v - p) as i64).pow(2);
                steps.push(n & 31);
            }
            if best.as_ref().map_or(true, |b| wrong < b.0) {
                best = Some((wrong, shift, steps, p));
            }
        }
        let (_, shift, steps, p) = best.expect("the largest step reaches every sample");
        was = p;
        out.extend((32u16 << shift).to_be_bytes());
        for k in steps.chunks(3) {
            out.extend(((k[0] << 10 | k[1] << 5 | k[2]) as u16).to_be_bytes());
        }
    }
}

/// The disc's file of these lines, checked against the one we made.
pub fn build(a: &Arcade, rom: &[u8], file: &VoiceFile) -> Result<Vec<u8>, String> {
    let mut out = vec![0u8; 8 * ENTRIES];
    for line in a.lines.iter().filter(|l| file.lines.contains(&l.id)) {
        let data = rom.get(line.at..line.at + line.length).ok_or("The patch's arcade lines are damaged. Please report this.")?;
        let samples = resample(a, data, line.gain);
        let entry = [(out.len() as u32).to_be_bytes(), (samples.len() as u32).to_be_bytes()].concat();
        out[8 * line.id..8 * line.id + 8].copy_from_slice(&entry);
        pack(samples, &mut out);
    }
    if out.len() != file.size || sha1_hex(&out) != file.sha1 {
        return Err(format!("The arcade's voice lines ({}) came out wrong (their SHA-1 differs from ours). Please report this.", file.name));
    }
    Ok(out)
}
