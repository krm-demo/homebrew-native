# th-tool from Homebrew

```sh
brew install krm-demo/native/th-tool
th-tool eval '1 + 2'
th-tool --version
```

`th-tool --version` names the jars on Maven Central (`io.github.krm-demo:th-tool:<version>`) that the binary was
built from, and the workflow run that built it.

- Update: `brew upgrade th-tool`
- Remove: `brew uninstall th-tool && brew untap krm-demo/native`

The formula, [`Formula/th-tool.rb`](../Formula/th-tool.rb), downloads the archive for your system from the
[GitHub release of krm-demo/core-utils](https://github.com/krm-demo/core-utils/releases) and checks its SHA-256.
The workflow [`th-tool.yml`](../.github/workflows/th-tool.yml) writes it for every release.

Documentation of th-tool: [krm-demo/core-utils/th-tool](https://github.com/krm-demo/core-utils/tree/main/th-tool).
