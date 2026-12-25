$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$arch = [System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture.ToString()
switch ($arch) {
  'X64' {
    $url = 'https://github.com/arran4/g2/releases/download/v0.0.113/g2_0.0.113_windows_amd64.zip'
    $checksum = 'ced0a49bb31fdd8889cc960a974f604a51fa2212557530264091e327a6c71a23'
  }
  'Arm64' {
    $url = 'https://github.com/arran4/g2/releases/download/v0.0.113/g2_0.0.113_windows_arm64.zip'
    $checksum = '7811ffa37282193cbdf80044dd75e023e55be0ab0fe43ae63e605e7c9c5f1409'
  }
  default { throw "Unsupported architecture: $arch" }
}
Install-ChocolateyZipPackage -PackageName 'g2' -Url $url -Checksum $checksum -ChecksumType 'sha256' -UnzipLocation $toolsDir
if (-not (Test-Path (Join-Path $toolsDir 'g2.exe') -PathType Leaf)) {
  throw 'Expected executable missing from downloaded archive'
}

