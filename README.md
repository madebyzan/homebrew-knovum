# Homebrew tap for Knovum

```
brew tap madebyzan/knovum
brew install --cask madebyzan/knovum/knovum
```

Homebrew 7 refuses to load casks from an untrusted tap, so the first install also needs

```
brew trust --cask madebyzan/knovum/knovum
```

That command only records a decision on your own machine; it is not something the tap author can do for
you.

Knovum is a local-first desktop knowledge workspace (MIT, Tauri 2 + Rust + Vue 3) for macOS 14 or later,
Apple Silicon and Intel. Windows installers are on the releases page, and there is no Linux build.

The cask installs the same DMG the GitHub release publishes. `brew upgrade --cask knovum` follows the
latest release through `livecheck`.

Current builds are ad-hoc signed and not notarized by Apple. Homebrew does not set the quarantine
attribute, so an install through this tap opens without the Gatekeeper prompt; a DMG downloaded by hand
still needs right-click → Open the first time. See the README in the main repository for the exact state.

## No zap stanza, deliberately

`brew uninstall --cask knovum` removes `Knovum.app` and nothing else. There is no `zap` for the
application support directory, because that is where the knowledge library lives: the SQLite databases,
the managed source files, and anything the user put there. Deleting someone's research corpus as a
side effect of uninstalling an app is not acceptable, so it has to be done by hand, on purpose.
