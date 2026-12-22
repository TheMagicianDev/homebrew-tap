# homebrew-tap

Homebrew tap for [TheMagicianDev](https://github.com/TheMagicianDev) command-line tools.

## Available Formulae

| Formula | Description |
| :--- | :--- |
| [`agyp`](https://github.com/TheMagicianDev/agyp) | Run multiple isolated Antigravity CLI (`agy`) profiles side by side |

For usage and full documentation, visit each formula's linked repository.

## Install

```sh
brew install TheMagicianDev/tap/agyp
```

Or tap first:

```sh
brew tap TheMagicianDev/tap
brew install agyp
```

## Upgrade

```sh
brew update
brew upgrade agyp
```

## Uninstall

```sh
brew uninstall agyp
brew untap TheMagicianDev/tap
```

## Updating a Release

1. Push a release tag (for example `v0.1.0`) in `TheMagicianDev/agyp`.
2. Compute the tarball SHA-256:

   ```sh
   curl -fsSL https://github.com/TheMagicianDev/agyp/archive/refs/tags/v0.1.0.tar.gz | shasum -a 256
   ```

3. Update `url` and `sha256` in `Formula/agyp.rb`.
4. Verify locally before pushing:

   ```sh
   brew install --build-from-source ./Formula/agyp.rb
   brew test agyp
   ```

## License

[MIT](LICENSE)
