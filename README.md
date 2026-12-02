# homebrew-tfplanview

Homebrew tap for [tfplanview](https://github.com/derbylock/tfplanview), a
macOS GUI for `terraform plan` with a resource tree and side-by-side
old → new diff.

Install:

```sh
brew tap derbylock/tfplanview
brew install tfplanview
```

The formula builds from source with the system Swift toolchain, so Xcode or
the Command Line Tools must be installed.

Updating: tags on the main repo become new formula versions
(`Formula/tfplanview.rb`).
