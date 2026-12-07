# Excellent for Homebrew

```sh
brew install --cask excellent-so/tap/excellent
```

[Excellent](https://www.excellent.so) shows what your AI agents did, from the logs they keep on your Mac. Scanning is free and needs no account. It needs a Mac with Apple silicon and macOS 14 or later.

- **Updates:** the app updates itself. `brew upgrade --cask --greedy excellent` also works.
- **Uninstall:** `brew uninstall --cask excellent` removes the app and leaves your data in place.
- **Checksum:** the cask pins the SHA-256 of the signed, notarized disk image, also published at [excellent.so/download/mac/SHA256SUMS](https://www.excellent.so/download/mac/SHA256SUMS).

A job that runs every six hours reads the app's update feed and updates the cask after a release. It stops if the file's checksum isn't the published one.
