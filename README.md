# Lishdev Tap

## Formulae

- `deskhold`: save and restore macOS window layouts across monitors and desktops (Spaces). Source: https://github.com/lishdev/deskhold

```
brew install lishdev/tap/deskhold
```

## How do I install packages?

`brew install lishdev/tap/<package>`

You can also run `brew tap lishdev/tap` and then install by name.
If a formula and a cask share a name, use `brew install --cask` to select the cask.

Or, in a `brew bundle` `Brewfile`:

```ruby
tap "lishdev/tap"
brew "<formula>"
cask "<cask>"
```

## Documentation

`brew help`, `man brew` or check [Homebrew's documentation](https://docs.brew.sh).
