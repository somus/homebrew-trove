# Homebrew tap for Trove

[Trove](https://github.com/somus/trove) is private search over every file you own, on your own devices.

```sh
brew install --cask somus/trove/trove
```

This installs the Mac app (macOS 13 or later, Apple silicon) and puts the `trove` command on your `PATH`.
Trove keeps itself up to date, so `brew upgrade` leaves it alone unless you pass `--greedy`.

`brew uninstall --cask trove` removes the app. Add `--zap` to remove the index and settings too. The device
key stays in the login Keychain, under the service `Trove`.

The cask is updated by Trove's release workflow.
