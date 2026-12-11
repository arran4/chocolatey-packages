# Arran's Chocolatey packages

[Browse the searchable package catalogue](https://arran4.github.io/chocolatey-packages/). The catalogue documents these recipes; it does not host a package feed.

Chocolatey recipes for Windows applications developed by Arran Ubels. Intended for general use and personal development environments.

## Status

The first package, Pull Packager, has been published and installed successfully in native Windows CI. It is not yet a Chocolatey online source; the package recipes will download and checksum upstream executable archives rather than store those archives in Git.

## Get the package collection

Install [Chocolatey](https://docs.chocolatey.org/en-us/choco/setup/) and Git, then clone:

```powershell
git clone https://github.com/arran4/chocolatey-packages.git
cd chocolatey-packages
```

Browse [available recipes](packages/). The [Pull Packager recipe](packages/pull-packager/) is available.

## Build a package and install from a local source

Open an elevated PowerShell terminal and review the nuspec and tools scripts. For example:

```powershell
cd packages\pull-packager
choco pack
choco install pull-packager --source . --yes
pull-packager help
```

The local source is the directory containing the generated .nupkg. No additional online package feed is needed for this method.

## Update or remove

Pull updated recipes using `git pull --ff-only` from the collection root, rebuild with `choco pack`, then run `choco upgrade <package-id> --source . --yes` in the package directory. Remove using `choco uninstall <package-id>`.

## Package updates and support

See [update releases](https://github.com/arran4/chocolatey-packages/releases), [Chocolatey documentation](https://docs.chocolatey.org/), and [application repositories](https://arran4.github.io/). Report packaging problems in [issues](https://github.com/arran4/chocolatey-packages/issues).

## Maintainers

[Pull Packager](https://arran4.github.io/pull-packager/) retrieves recipes and builds and installs them in a disposable Windows environment before publishing. An online NuGet-compatible feed is not yet configured.
