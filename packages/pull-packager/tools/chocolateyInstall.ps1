$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$arch = [System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture.ToString()
switch ($arch) {
  'X64' {
    $url = 'https://github.com/arran4/pull-packager/releases/download/v0.0.13/pull-packager_0.0.13_windows_amd64.zip'
    $checksum = '6b247e909dfdf25bf20fcd333959b53ef3a3e720f1ef5e4707856937763d786c'
  }
  'Arm64' {
    $url = 'https://github.com/arran4/pull-packager/releases/download/v0.0.13/pull-packager_0.0.13_windows_arm64.zip'
    $checksum = '20917313ee5cc4265c15d682c1d08f0a50096e4284b2de529e2d1fe19fe608b7'
  }
  default { throw "Unsupported architecture: $arch" }
}
Install-ChocolateyZipPackage -PackageName 'pull-packager' -Url $url -Checksum $checksum -ChecksumType 'sha256' -UnzipLocation $toolsDir
if (-not (Test-Path (Join-Path $toolsDir 'pull-packager.exe') -PathType Leaf)) {
  throw 'Expected executable missing from downloaded archive'
}
