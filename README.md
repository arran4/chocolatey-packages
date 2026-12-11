# chocolatey-packages

**Candidate verification only; native publication not enabled.**

Chocolatey package recipe collection. Each packages/<id>/ directory contains a nuspec and tools/chocolateyInstall.ps1 (and uninstall script if needed). choco pack produces a .nupkg; validate via local source before publishing. Git is not itself a Chocolatey feed.

## Synchronisation

The manual Pull workflow uses [Pull Packager](https://github.com/arran4/pull-packager) once public and accessible. Edit `.pull-packaging.txtar` to list trusted producer repositories. The workflow stages files and uploads a candidate artifact, without committing or publishing. Review the candidate before enabling a permanent publishing pipeline. No changes to source repositories are needed until explicitly approved.

## Verification

Manual verification and package changes on main or PRs run the native validation workflow. The pull workflow stages and verifies candidates using a read-only token. Chocolatey packs supplied nuspec recipes. A real feed and native installation verification are separate. Scheduled jobs are gated while private and until PULL_PACKAGER_ENABLED=true. No publication is enabled.
