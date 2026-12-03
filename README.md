# BobWithHuman Homebrew tap

```sh
brew tap bobwithhuman/tap
brew trust bobwithhuman/tap
brew install --cask withhuman
```

Homebrew asks for a tap outside its own to be trusted once (`brew trust`) before it installs from it.

WithHuman watches the tool calls your AI coding agents (Claude Code, Codex, Cursor and others) make, and stops the ones you never asked for. The app carries its own engine.

The cask follows the releases of [withhuman-core](https://github.com/BobWithHuman/withhuman-core/releases); it is moved to each new version automatically. The app also updates itself.
