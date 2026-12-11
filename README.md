# Chocolatey packages

Chocolatey package recipes. The Git repository contains metadata and installation scripts, not an online NuGet feed. Packages download the original upstream binaries and validate their checksums. Review a recipe, run `choco pack` in the package directory, and install using a local source directory containing the resulting `.nupkg`.

Daily retrieval is enabled by the repository variable `PULL_PACKAGER_ENABLED=true`. Manual dispatch retrieves and validates candidates before publishing recipe changes. The verification workflow builds and installs packages on Windows from a disposable local feed; an online feed is not yet configured.
