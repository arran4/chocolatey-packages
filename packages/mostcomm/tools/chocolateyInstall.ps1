$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$arch = [System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture.ToString()
switch ($arch) {
  'X64' {
    $url = 'https://github.com/arran4/mostcomm/releases/download/v1.2.12/mostcomm_1.2.12_windows_amd64.zip'
    $checksum = '97935fc6e108cdbd4aae0cf360750c6cf340f56e19bfdd531e3bc8dfeff59574'
  }
  'Arm64' {
    $url = 'https://github.com/arran4/mostcomm/releases/download/v1.2.12/mostcomm_1.2.12_windows_arm64.zip'
    $checksum = 'c6f44937505d970ca1905c47216c9fd955d795abe6170c2b974042008d132328'
  }
  default { throw "Unsupported architecture: $arch" }
}
Install-ChocolateyZipPackage -PackageName 'mostcomm' -Url $url -Checksum $checksum -ChecksumType 'sha256' -UnzipLocation $toolsDir
if (-not (Test-Path (Join-Path $toolsDir 'mostcomm.exe') -PathType Leaf)) {
  throw 'Expected executable missing from downloaded archive'
}

