# krm-demo/homebrew-native

[th-tool docs](https://github.com/krm-demo/core-utils/tree/main/th-tool#readme) · [core-utils](https://github.com/krm-demo/core-utils) · [th-tool-native](https://github.com/krm-demo/th-tool-native) · **homebrew-native** · [scoop-native](https://github.com/krm-demo/scoop-native) · [linux-native](https://github.com/krm-demo/linux-native)

A [Homebrew](https://brew.sh) tap with native command-line tools of [krm-demo](https://github.com/krm-demo):
single binaries made by [GraalVM native-image](https://www.graalvm.org/latest/reference-manual/native-image/),
no Java needed.

| Tool | Install | What it is |
| --- | --- | --- |
| [th-tool](th-tool/README.md) | `brew install krm-demo/native/th-tool` | renders Thymeleaf templates (Markdown, HTML, any text) with JSON and properties as variables |

Works on macOS (Apple silicon and Intel) and Linux (x64, arm64).

## Other channels

- every system, and how the binaries are built and checked: [krm-demo/th-tool-native](https://github.com/krm-demo/th-tool-native) (`install.sh`, archives)
- Windows: [krm-demo/scoop-native](https://github.com/krm-demo/scoop-native) (`scoop install`)
- Ubuntu, RHEL 9, Amazon Linux 2023: [krm-demo/linux-native](https://github.com/krm-demo/linux-native) (`apt`, `dnf`)

## How the formulas get here

Nobody edits `Formula/` by hand. Every 30 minutes
[`.github/workflows`](.github/workflows) looks at the latest release of
[krm-demo/th-tool-native](https://github.com/krm-demo/th-tool-native) (the native binaries). When it is newer, it writes the formula from the checksums of the release, runs `brew install`
and `brew test` on macOS and Linux, and commits the formula only if they pass.

When GitHub has no runner for a test (it happens to `macos-latest`; only GitHub's annotation "The job was not
acquired by Runner ..." counts), the test gets a second try. If that gets no runner either, a passed run on the
owner's Mac counts for that system. Without one, the formula is committed with that system **not tested**, and the
release notes say so. A test that ran and failed always blocks ([scripts/test-gate.py](scripts/test-gate.py),
core-utils#282). The run on the owner's Mac is `scripts/local-test.sh <version> --record`, run by the owner's
session (no self-hosted runner: a pull request from a fork could run code on the Mac). It writes the formula as the
workflow does and checks its syntax, its URL and sha256 for that Mac, and the assertions of its `test do`. It leaves
the owner's Homebrew alone and writes `local-tests/<version>/<runner>.json` on the branch `local-tests`. The gate takes
the record only for the same version, architecture and binary. A pull request runs the tests and commits nothing.

After publishing, the workflow creates a release `th-tool-<version>` here, with what was tested and the run:
**Watch → Custom → Releases** on this repository to get an e-mail for every version that reaches this channel.

## th-tool itself

What th-tool does, its commands, templates and examples, and the JVM version through JBang:
[krm-demo/core-utils → th-tool](https://github.com/krm-demo/core-utils/tree/main/th-tool#readme). Its sources and
issues are there too.
