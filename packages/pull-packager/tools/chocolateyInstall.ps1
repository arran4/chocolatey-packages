$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$arch = [System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture.ToString()
switch ($arch) {
  'X64' {
    $url = 'https://github.com/arran4/pull-packager/releases/download/v0.0.9/pull-packager_0.0.9_windows_amd64.zip'
    $checksum = 'c161cf39b7024530411df22d107eb79f27745ee6b66be719e7cdba17d855ab5d'
  }
  'Arm64' {
    $url = 'https://github.com/arran4/pull-packager/releases/download/v0.0.9/pull-packager_0.0.9_windows_arm64.zip'
    $checksum = '8703964f1ad2f5e400d046565e0588e7a5cd9ca9432149046cf962a62024618c'
  }
  default { throw "Unsupported architecture: $arch" }
}
Install-ChocolateyZipPackage -PackageName 'pull-packager' -Url $url -Checksum $checksum -ChecksumType 'sha256' -UnzipLocation $toolsDir
if (-not (Test-Path (Join-Path $toolsDir 'pull-packager.exe') -PathType Leaf)) {
  throw 'Expected executable missing from downloaded archive'
}
