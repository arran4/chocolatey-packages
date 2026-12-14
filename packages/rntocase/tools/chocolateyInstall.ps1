$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$arch = [System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture.ToString()
switch ($arch) {
  'X64' {
    $url = 'https://github.com/arran4/rntocase/releases/download/v0.3.6/rntocase_0.3.6_windows_amd64.zip'
    $checksum = '8ee1e305c7bbc2ccf8ceda9fd75e624f398952fa12237f2ecc1a621117260665'
  }
  'Arm64' {
    $url = 'https://github.com/arran4/rntocase/releases/download/v0.3.6/rntocase_0.3.6_windows_arm64.zip'
    $checksum = '488e294d959a3f7d87a1963054d5a9877d6fbd2f9752e46511ea61d998d073f2'
  }
  default { throw "Unsupported architecture: $arch" }
}
Install-ChocolateyZipPackage -PackageName 'rntocase' -Url $url -Checksum $checksum -ChecksumType 'sha256' -UnzipLocation $toolsDir
if (-not (Test-Path (Join-Path $toolsDir 'rntocase.exe') -PathType Leaf)) {
  throw 'Expected executable missing from downloaded archive'
}

