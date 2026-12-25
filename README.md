# cli-tools

![Project preview](docs/project-preview.webp)

Actual terminal commands with non-private sample strings.

Small text-processing and clipboard tools for the command line.

| Tool | Purpose |
| --- | --- |
| `dequote` | Remove surrounding double quotes (Python and Rust). |
| [`tee`](rs/tee/README.md) | Copy stdin to stdout and one or more files; use `-a` to append. |
| [`kv-splitter`](rs/kv-splitter/README.md) | Format PATH, cookies and duplicate CRLFs; supports custom separators. |

```powershell
echo '"hello"' | rs/release/dequote.exe
echo "hello" | rs/release/tee.exe output.txt
echo "C:\Path1;C:\Path2" | rs/release/kv-splitter.exe -p path
```

`cmd/` contains Windows clipboard helpers (`dequote.cmd`, `kvpath.cmd`, `kvcookies.cmd`, `denewline.cmd`); `pasta` and clipboard copy are from [dotfiles-cli-tools](https://github.com/ChrisTorng/dotfiles-cli-tools).

## Build

```sh
cd rs
cargo build --release --bins
cargo test
```

Binaries are in `target/release/`; [Rust guide](rs/RustInstructions.md). CI builds workspace binaries and publishes release tags.

## License

[MIT License](LICENSE).
