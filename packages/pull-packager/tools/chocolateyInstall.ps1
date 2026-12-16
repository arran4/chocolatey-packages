$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$arch = [System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture.ToString()
switch ($arch) {
  'X64' {
    $url = 'https://github.com/arran4/pull-packager/releases/download/v0.1.15/pull-packager_0.1.15_windows_amd64.zip'
    $checksum = 'ccc6385f197bbc93674aced40884d60c84594309e04a5751eac822fd041be6c0'
  }
  'Arm64' {
    $url = 'https://github.com/arran4/pull-packager/releases/download/v0.1.15/pull-packager_0.1.15_windows_arm64.zip'
    $checksum = '6d7101f0ea56f5416179762b59ade5a330c1a31d0248620cb2cc5b9b9df14815'
  }
  default { throw "Unsupported architecture: $arch" }
}
Install-ChocolateyZipPackage -PackageName 'pull-packager' -Url $url -Checksum $checksum -ChecksumType 'sha256' -UnzipLocation $toolsDir
if (-not (Test-Path (Join-Path $toolsDir 'pull-packager.exe') -PathType Leaf)) {
  throw 'Expected executable missing from downloaded archive'
}

