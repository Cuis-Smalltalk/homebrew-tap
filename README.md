# Cuis Smalltalk Homebrew Tap

Installs [cuisenv](https://github.com/Cuis-Smalltalk/cuisenv) with [Homebrew](https://brew.sh):

```sh
brew install cuis-smalltalk/tap/cuisenv
```

## Contributing

To change `cuisenv`, go to [its repository](https://github.com/Cuis-Smalltalk/cuisenv#contributing).

To change how it is installed:

1. Fork and clone this repository.
2. In your clone, change `Formula/cuisenv.rb`.
3. Test it on your computer, as shown below.
4. Open a pull request. The installation is tested there too.

### Testing your formula

With `cuisenv` already installed, copy your formula over the one Homebrew uses, install it and test it:

```sh
cp Formula/cuisenv.rb "$(brew --repository cuis-smalltalk/tap)/Formula/"
brew reinstall cuis-smalltalk/tap/cuisenv
brew test cuis-smalltalk/tap/cuisenv
```

To go back to the official one:

```sh
git -C "$(brew --repository cuis-smalltalk/tap)" restore .
brew reinstall cuis-smalltalk/tap/cuisenv
```
