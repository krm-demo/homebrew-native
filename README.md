# krm-demo/homebrew-native

A [Homebrew](https://brew.sh) tap with native command-line tools of [krm-demo](https://github.com/krm-demo):
single binaries made by [GraalVM native-image](https://www.graalvm.org/latest/reference-manual/native-image/),
no Java needed.

| Tool | Install | What it is |
| --- | --- | --- |
| [th-tool](th-tool/README.md) | `brew install krm-demo/native/th-tool` | renders Thymeleaf templates (Markdown, HTML, any text) with JSON and properties as variables |

Works on macOS (Apple silicon and Intel) and Linux (x64, arm64).

## Other channels

- Windows: [krm-demo/scoop-native](https://github.com/krm-demo/scoop-native) (`scoop install`)
- Ubuntu, RHEL 9, Amazon Linux 2023: [krm-demo/linux-native](https://github.com/krm-demo/linux-native) (`apt`, `dnf`)

## How the formulas get here

Nobody edits `Formula/` by hand. Every 30 minutes
[`.github/workflows`](.github/workflows) looks at the latest release of
[krm-demo/th-tool-native](https://github.com/krm-demo/th-tool-native) (the native binaries). When it is newer, it writes the formula from the checksums of the release, runs `brew install`
and `brew test` on macOS and Linux, and commits the formula only if they pass.
