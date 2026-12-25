# sgnd/homebrew-tap

Homebrew formulae for the open command-line tools of sgnd, on macOS and Linux.

```sh
brew install sgnd/tap/kongkow
```

Homebrew adds this tap by itself the first time. To add it first: `brew tap sgnd/tap`.

| Formula | Tool |
|---|---|
| `cuwan` | Local command-line tool for grid trading bots on crypto exchanges ([sgnd/cuwan](https://github.com/sgnd/cuwan)) |
| `kongkow` | Command-line tool that posts to Telegram, Mastodon, Bluesky and a folder ([sgnd/kongkow](https://github.com/sgnd/kongkow)) |
| `trady` | Turn long recordings into short captioned clips on your own machine ([sgnd/trady](https://github.com/sgnd/trady)) |

## How a formula is made

Each formula installs the release archive of its tool, for macOS and Linux, on Apple silicon, ARM and Intel. The release workflow of the tool writes the formula on every tag that is its highest version: it reads the SHA-256 of each archive from the `checksums.txt` of that release (the first lines of a formula say whether that file was signed), and pushes the new formula here with a deploy key that can write to this repository only. Nobody edits a formula by hand.

Updates come with `brew upgrade`. A tool installed through Homebrew is upgraded through Homebrew.

## License

The formulae in this repository are under the BSD 2-Clause license ([LICENSE](LICENSE)). Each tool has its own license, named in its formula.
