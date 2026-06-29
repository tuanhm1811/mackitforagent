package cli

import "core:fmt"

TOP_USAGE :: `mackitforagent — multi-purpose macOS command-line tool

USAGE
  mackitforagent <command> [args...]

COMMANDS
  clean        Clean caches, logs, junk, and unused files
  clop         Optimise / downscale / convert images and videos
  shot         Take a screenshot (full screen or a specific app)
  update       Update mackitforagent itself to the latest release
  help [cmd]   Show help (optionally for a specific command)
  version      Print version

EXAMPLES
  mackitforagent clean
  mackitforagent clean --risky
  mackitforagent clean categories
  mackitforagent clop -o photo.jpg
  mackitforagent clop -d 0.5 ~/Videos/clip.mp4
  mackitforagent shot
  mackitforagent shot -s
  mackitforagent shot -l
  mackitforagent update
  mackitforagent update --check
  mackitforagent help clean
`

CLEAN_USAGE :: `mackitforagent clean — disk cleaner for macOS

USAGE
  mackitforagent clean [flags]                 Interactive scan → select → clean
  mackitforagent clean <subcommand> [flags]

FLAGS (default interactive mode)
  -r, --risky            Include risky categories (downloads, iOS backups, …)
  -f, --file-picker      Force file picker for ALL supported categories
  -A, --absolute-paths   Show absolute paths instead of abbreviated
      --no-progress      Disable progress bars

SUBCOMMANDS
  deep                   Deep clean — scan everything, safe categories pre-picked
  uninstall              Remove apps + leftovers (bundle-id aware)
  insights               Show where disk space went (largest dirs/files)
  monitor                Live CPU/memory/disk/network/power dashboard
  maintenance            Maintenance tasks (DNS flush, purgeable, snapshots)
  categories             List the cleanable categories
  config                 Manage ~/.mackitforagent/clean/config.json
  backup                 Manage pre-delete backups

EXAMPLES
  mackitforagent clean
  mackitforagent clean deep
  mackitforagent clean --risky -f
  mackitforagent clean insights ~/Library
  mackitforagent clean monitor
  mackitforagent clean monitor --json
  mackitforagent clean uninstall --dry-run
  mackitforagent clean maintenance --dns
`

print_top_help :: proc() {
	fmt.print(TOP_USAGE)
}

SHOT_USAGE :: `mackitforagent shot — take a macOS screenshot

USAGE
  mackitforagent shot              Interactive picker (type to filter, ↑↓ navigate, ⏎ select)
  mackitforagent shot -s           Capture the whole screen
  mackitforagent shot -l           List running GUI apps with PID and name
  mackitforagent shot -p <pid>     Capture the app with the given PID

All screenshots are saved to ~/Desktop as .png files.
First run may prompt for Screen Recording permission in System Settings → Privacy.

EXAMPLES
  mackitforagent shot
  mackitforagent shot -s
  mackitforagent shot -l
  mackitforagent shot -p 1234
`

CLOP_USAGE :: `mackitforagent clop — optimise, downscale, convert media files

USAGE
  mackitforagent clop -o <path>              Optimise in place (same format)
  mackitforagent clop -d <factor> <path>     Downscale by factor (0.5 or 50%)
  mackitforagent clop -c <format> <path>     Convert image to webp|heic|avif
  mackitforagent clop -s <path>              Strip EXIF metadata

If <path> is a directory, every supported file inside is processed.
Add -r to recurse into subdirectories. Add -a for aggressive presets.
Add -k to keep an .orig backup beside each modified file.

OPERATIONS
  -o, --optimise            pngquant / jpegoptim / gifsicle / ffmpeg
  -d, --downscale  <f>      vipsthumbnail (images), ffmpeg -vf scale (videos)
  -c, --convert    <fmt>    cwebp (webp), heif-enc (heic, avif)
  -s, --stripexif           exiftool (keeps orientation only)

MODIFIERS
  -a, --aggressive          stronger compression (visible quality loss)
  -r, --recursive           recurse into subdirectories
  -k, --keep                save <path>.orig before overwriting
  -h, --help                show this help

SUPPORTED EXTENSIONS
  images:  .png .jpg .jpeg .gif
  videos:  .mp4 .mov .m4v
  pdfs:    .pdf  (planned; currently skipped)

EXAMPLES
  mackitforagent clop -o ~/Pictures/screenshot.png
  mackitforagent clop -o ~/Pictures -r          # all images+videos under ~/Pictures
  mackitforagent clop -d 50% ~/Videos/clip.mp4
  mackitforagent clop -c webp ~/Pictures/cover.png
  mackitforagent clop -s ~/Phone/IMG_2156.jpg

REQUIRED TOOLS
  clop shells out to format-specific CLIs. On first use of a format,
  if the tool is missing, mackitforagent will prompt to brew install it (declines
  silently in non-interactive contexts). Toolchain:
    images:  pngquant jpegoptim gifsicle vips webp libheif exiftool
    videos:  ffmpeg

  To install everything up front:
    brew install pngquant jpegoptim gifsicle ffmpeg vips webp libheif exiftool
`

UPDATE_USAGE :: `mackitforagent update — pull the latest release binary

USAGE
  mackitforagent update              Check for a new release; install it if found.
  mackitforagent update --check      Only report whether a newer release exists.
                              Exits non-zero when an update is available.
  mackitforagent update --force      Re-run the installer even if already current.

ENVIRONMENT
  PREFIX=<dir>                Install dir for the new binary
                              (forwarded to the install script).
  VERSION=<x.y.z>             Pin a specific release instead of latest.

EXAMPLES
  mackitforagent update
  mackitforagent update --check
  PREFIX=$HOME/.local/bin mackitforagent update
`

print_help :: proc(topic: string) {
	switch topic {
	case "", "help":
		fmt.print(TOP_USAGE)
	case "clean":
		fmt.print(CLEAN_USAGE)
	case "clop":
		fmt.print(CLOP_USAGE)
	case "shot":
		fmt.print(SHOT_USAGE)
	case "update":
		fmt.print(UPDATE_USAGE)
	case:
		fmt.eprintfln("mackitforagent help: unknown topic %q", topic)
		fmt.eprint(TOP_USAGE)
	}
}
