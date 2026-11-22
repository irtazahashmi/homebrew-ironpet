# homebrew-ironpet

Homebrew tap for [IronPet](https://github.com/irtazahashmi/ironpet), the desktop pet for macOS that watches your coding agents.

```bash
brew install --cask irtazahashmi/ironpet/ironpet
```

Apple Silicon and macOS 14 (Sonoma) or later. The cask downloads the notarized DMG from the matching IronPet release.

## Updating the cask for a new release

1. Download the release's `IronPet-<version>.dmg.sha256` and copy its hash.
2. In `Casks/ironpet.rb`, set `version` and `sha256`.
3. Check the cask with `brew style --cask irtazahashmi/ironpet/ironpet` (after `brew tap irtazahashmi/ironpet`).
4. Commit and push to `main`.

`brew uninstall --cask ironpet` removes the app and its hooks in your agents' config files. `brew uninstall --zap --cask ironpet` also deletes its preferences, saved state, stored voiceprints and the hook scripts in `~/.ironpet/bin`. Your chats, notes and settings in `~/.ironpet` are kept.
