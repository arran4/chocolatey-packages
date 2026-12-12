$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$arch = [System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture.ToString()
switch ($arch) {
  'X64' {
    $url = 'https://github.com/arran4/header/releases/download/v0.0.8/header_0.0.8_windows_amd64.zip'
    $checksum = '78666a8a68780149780f93217e454dd524624de9ff7e7a745c2793d235f416ee'
  }
  'Arm64' {
    $url = 'https://github.com/arran4/header/releases/download/v0.0.8/header_0.0.8_windows_arm64.zip'
    $checksum = 'b030ac42937e937568cbd641005a28284ee8caafddd8f1ef61c0343d9ec09226'
  }
  default { throw "Unsupported architecture: $arch" }
}
Install-ChocolateyZipPackage -PackageName 'header' -Url $url -Checksum $checksum -ChecksumType 'sha256' -UnzipLocation $toolsDir
if (-not (Test-Path (Join-Path $toolsDir 'header.exe') -PathType Leaf)) {
  throw 'Expected executable missing from downloaded archive'
}

