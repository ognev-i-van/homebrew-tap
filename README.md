# ognev-i-van/tap

Homebrew formulae by [ognev-i-van](https://github.com/ognev-i-van).

- [MacCofe](https://github.com/ognev-i-van/maccofe): keeps a MacBook running with the lid closed.

```sh
brew install ognev-i-van/tap/maccofe
```

## Releasing a new version

1. In the app repository, set the version in `Cargo.toml` and `Info.plist`, run the tests, then push a tag such as `v0.2.0`.
2. Update `url` in `Formula/maccofe.rb` and set `sha256` to the output of `curl -sL <url> | shasum -a 256`.
3. Run `brew reinstall --build-from-source ognev-i-van/tap/maccofe`, `brew test maccofe` and `brew audit --strict --formula ognev-i-van/tap/maccofe`, then push.
