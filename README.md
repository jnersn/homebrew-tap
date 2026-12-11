# jnersn/homebrew-tap

Homebrew formulas for my command line tools.

```sh
brew install jnersn/tap/store-previews
```

To install by short name (`brew install store-previews`), tap and trust this
tap once:

```sh
brew tap jnersn/tap
brew trust jnersn/tap
```

| Formula | Description |
| --- | --- |
| [app-store-listing](https://github.com/jnersn/app-store-listing) | Keep an iOS or macOS App Store listing in Git and sync it with App Store Connect |
| [store-previews](https://github.com/jnersn/store-previews) | Render App Store preview images from screenshots and a JSON config |

Formulas install from the tagged release source. store-previews is compiled,
so it needs Xcode or the Command Line Tools; app-store-listing is a Python
script and uses the system `python3` and `openssl`. A scheduled workflow updates each
formula when its project publishes a new release.

[web-brand-assets](https://github.com/jnersn/web-brand-assets) moved to npm:
`npx web-brand-assets` or `npm i -D web-brand-assets`.

## License

MIT. See [LICENSE](LICENSE).
