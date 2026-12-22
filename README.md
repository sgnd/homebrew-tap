# sgnd/homebrew-tap

Homebrew formulae for the open command-line tools of sgnd.

```sh
brew install sgnd/tap/kongkow
```

Homebrew adds this tap by itself the first time. To add it first: `brew tap sgnd/tap`.

| Formula | Tool |
|---|---|
| `kongkow` | Command-line tool that posts to Telegram, Mastodon, Bluesky and a folder ([sgnd/kongkow](https://github.com/sgnd/kongkow)) |

## How a formula is made

Each formula installs the signed release archive of its tool, for macOS and Linux, on Apple silicon, ARM and Intel. The release workflow of the tool writes the formula on every tag that is its highest version: it reads the SHA-256 of each archive from the `checksums.txt` it has just signed for that release, and pushes the new formula here with a deploy key that can write to this repository only. Nobody edits a formula by hand.

Updates come with `brew upgrade`. A tool installed through Homebrew is upgraded through Homebrew.

## License

The formulae in this repository are under the BSD 2-Clause license ([LICENSE](LICENSE)). Each tool has its own license, named in its formula.
