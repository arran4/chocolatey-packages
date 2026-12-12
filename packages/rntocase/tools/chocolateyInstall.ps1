$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$arch = [System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture.ToString()
switch ($arch) {
  'X64' {
    $url = 'https://github.com/arran4/rntocase/releases/download/v0.3.4/rntocase_0.3.4_windows_amd64.zip'
    $checksum = '1b8e6b4ade32b5856b3fefb6639c88b260b9ab690bd48cf8503c3bc364d412ce'
  }
  'Arm64' {
    $url = 'https://github.com/arran4/rntocase/releases/download/v0.3.4/rntocase_0.3.4_windows_arm64.zip'
    $checksum = 'dc53a9068669c10e8ea915fdaed12bebdeb796aa4d2ad147a45a7c8fd27d0fb2'
  }
  default { throw "Unsupported architecture: $arch" }
}
Install-ChocolateyZipPackage -PackageName 'rntocase' -Url $url -Checksum $checksum -ChecksumType 'sha256' -UnzipLocation $toolsDir
if (-not (Test-Path (Join-Path $toolsDir 'rntocase.exe') -PathType Leaf)) {
  throw 'Expected executable missing from downloaded archive'
}

