# Cuis Smalltalk Homebrew Tap

Installs [cuisenv](https://github.com/Cuis-Smalltalk/cuisenv):

```sh
brew install cuis-smalltalk/tap/cuisenv
```

## Contributing

To change `cuisenv`, go to [its repository](https://github.com/Cuis-Smalltalk/cuisenv#contributing).

To change how it is installed:

1. Fork and clone this repository.
2. Change `Formula/cuisenv.rb`.
3. Open a pull request.

Commits must follow [Conventional Commits](https://www.conventionalcommits.org) to make it easier to infer the next [semantic version](https://semver.org).

### Testing your formula

With `cuisenv` already installed:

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
