$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$arch = [System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture.ToString()
switch ($arch) {
  'X64' {
    $url = 'https://github.com/arran4/g2/releases/download/v0.0.116/g2_0.0.116_windows_amd64.zip'
    $checksum = 'aac525ee313fa80c33c0ea0b7e973d611cf3d6d8333b88bfd49c8b50e16be417'
  }
  'Arm64' {
    $url = 'https://github.com/arran4/g2/releases/download/v0.0.116/g2_0.0.116_windows_arm64.zip'
    $checksum = '6122704441ae41b0025b9f28357dfe34ab3ef5bf7b472f286203c0583a8e44ae'
  }
  default { throw "Unsupported architecture: $arch" }
}
Install-ChocolateyZipPackage -PackageName 'g2' -Url $url -Checksum $checksum -ChecksumType 'sha256' -UnzipLocation $toolsDir
if (-not (Test-Path (Join-Path $toolsDir 'g2.exe') -PathType Leaf)) {
  throw 'Expected executable missing from downloaded archive'
}

