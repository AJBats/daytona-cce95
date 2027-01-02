// No console window behind the app in release builds
#![cfg_attr(not(debug_assertions), windows_subsystem = "windows")]

use std::path::Path;

use daytona_ultimate_core::{builder, log};
use tauri::{AppHandle, Emitter};
use tauri_plugin_dialog::DialogExt;

/// Where the disc goes unasked: a folder of its own beside the app.
#[tauri::command]
fn out_dir() -> Option<String> {
    builder::default_out_dir()
}

/// Ask where the disc should go: it's written into a folder of its own in the one chosen.
#[tauri::command]
async fn pick_out_dir(app: AppHandle) -> Option<String> {
    tauri::async_runtime::spawn_blocking(move || {
        app.dialog().file().set_title("Choose where to write Daytona USA Ultimate").blocking_pick_folder()
    })
    .await
    .ok()
    .flatten()
    .and_then(|f| f.into_path().ok())
    .map(|p| p.join(builder::OUT_NAME).display().to_string())
}

#[tauri::command]
async fn pick(app: AppHandle) -> Option<String> {
    tauri::async_runtime::spawn_blocking(move || {
        app.dialog()
            .file()
            .set_title("Choose a disc: its .cue sheet, or a .zip of it")
            .add_filter("Disc image (.cue, .zip)", &["cue", "zip", "bin"])
            .blocking_pick_file()
    })
    .await
    .ok()
    .flatten()
    .and_then(|f| f.into_path().ok())
    .map(|p| p.display().to_string())
}

/// Ask for the arcade's ROM.
#[tauri::command]
async fn pick_rom(app: AppHandle) -> Option<String> {
    tauri::async_runtime::spawn_blocking(move || {
        app.dialog()
            .file()
            .set_title("Choose your Daytona USA arcade ROM: its .zip")
            .add_filter("Arcade ROM (.zip)", &["zip"])
            .add_filter("All files", &["*"])
            .blocking_pick_file()
    })
    .await
    .ok()
    .flatten()
    .and_then(|f| f.into_path().ok())
    .map(|p| p.display().to_string())
}

#[tauri::command]
async fn inspect(path: String) -> Result<builder::Report, String> {
    tauri::async_runtime::spawn_blocking(move || builder::inspect(Path::new(&path)))
        .await
        .map_err(|e| e.to_string())?
}

#[tauri::command]
async fn build(
    app: AppHandle,
    cce: String,
    dusa: String,
    arcade: Option<String>,
    out: String,
    options: Option<builder::Choices>,
) -> Result<builder::Done, String> {
    tauri::async_runtime::spawn_blocking(move || {
        builder::build(Path::new(&cce), Path::new(&dusa), arcade.as_deref().map(Path::new), Path::new(&out), &options.unwrap_or_default(), |p| {
            let _ = app.emit("build-progress", p);
        })
    })
    .await
    .map_err(|e| e.to_string())?
}

/// Show the file in the system's file browser.
#[tauri::command]
fn reveal(path: String) -> Result<(), String> {
    #[cfg(windows)]
    {
        use std::os::windows::process::CommandExt;
        std::process::Command::new("explorer").raw_arg(format!("/select,\"{path}\"")).spawn().map_err(|e| e.to_string())?;
    }
    #[cfg(target_os = "macos")]
    std::process::Command::new("open").args(["-R", &path]).spawn().map_err(|e| e.to_string())?;
    #[cfg(all(unix, not(target_os = "macos")))]
    std::process::Command::new("xdg-open")
        .arg(Path::new(&path).parent().unwrap_or(Path::new(".")))
        .spawn()
        .map_err(|e| e.to_string())?;
    Ok(())
}

/// The builder's log, for the page to offer with an error.
#[tauri::command]
fn log_path() -> String {
    log::path().display().to_string()
}

/// A line from the page for the log: its own errors.
#[tauri::command]
fn note(text: String) {
    log::line(&text);
}

/// The builder's version, which the page names under its title (1.0.0-beta.2: Beta 2).
#[tauri::command]
fn version() -> &'static str {
    env!("CARGO_PKG_VERSION")
}

/// `--inspect <disc>` and `--build <cce> <dusa> <out dir> [--option <id>=<value>]...
/// [--arcade <ROM>]`, without the window.
fn cli(args: &[String]) -> Option<i32> {
    match args.first().map(String::as_str) {
        Some("--inspect") if args.len() == 2 => Some(match builder::inspect(Path::new(&args[1])) {
            Ok(r) => {
                println!("{}: {}", r.game, r.name);
                0
            }
            Err(e) => {
                eprintln!("{e}");
                1
            }
        }),
        Some("--build") if args.len() >= 4 => {
            let (choices, rom) = match builder::parse_options(&args[4..]) {
                Ok(c) => c,
                Err(e) => {
                    eprintln!("{e}");
                    return Some(2);
                }
            };
            let r = builder::build(Path::new(&args[1]), Path::new(&args[2]), rom.as_deref(), Path::new(&args[3]), &choices, |p| {
                if let Some(l) = p.log {
                    println!("{:5.1}%  {l}", p.fraction * 100.0);
                }
            });
            Some(match r {
                Ok(d) => {
                    println!("{}", d.cue);
                    0
                }
                Err(e) => {
                    eprintln!("{e}");
                    1
                }
            })
        }
        _ => None,
    }
}

fn main() {
    log::start(&format!("Windows builder {}", env!("CARGO_PKG_VERSION")));
    let args: Vec<String> = std::env::args().skip(1).collect();
    if let Some(code) = cli(&args) {
        std::process::exit(code);
    }
    tauri::Builder::default()
        .plugin(tauri_plugin_dialog::init())
        .invoke_handler(tauri::generate_handler![pick, pick_rom, inspect, out_dir, pick_out_dir, build, reveal, log_path, note, version])
        .run(tauri::generate_context!())
        .expect("the app failed to start");
}
