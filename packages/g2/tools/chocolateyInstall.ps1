$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$arch = [System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture.ToString()
switch ($arch) {
  'X64' {
    $url = 'https://github.com/arran4/g2/releases/download/v0.0.115/g2_0.0.115_windows_amd64.zip'
    $checksum = '7645e6fe728795f54dd1e44cfc2a64051ad6d9e025d7969a0308fd37813569e3'
  }
  'Arm64' {
    $url = 'https://github.com/arran4/g2/releases/download/v0.0.115/g2_0.0.115_windows_arm64.zip'
    $checksum = '266478e5560effa02b94bd5485b24b154cffcd502542a570c661c9f235f6220a'
  }
  default { throw "Unsupported architecture: $arch" }
}
Install-ChocolateyZipPackage -PackageName 'g2' -Url $url -Checksum $checksum -ChecksumType 'sha256' -UnzipLocation $toolsDir
if (-not (Test-Path (Join-Path $toolsDir 'g2.exe') -PathType Leaf)) {
  throw 'Expected executable missing from downloaded archive'
}

