$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$arch = [System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture.ToString()
switch ($arch) {
  'X64' {
    $url = 'https://github.com/arran4/mvcommon/releases/download/v1.0.11/mvcommon_1.0.11_windows_amd64.zip'
    $checksum = '74074beac08d445ce62a5f65af0cb3855ccc64a3461c0be3efc75b1fa96ffeb6'
  }
  'Arm64' {
    $url = 'https://github.com/arran4/mvcommon/releases/download/v1.0.11/mvcommon_1.0.11_windows_arm64.zip'
    $checksum = 'dbe759f322ef96d50b4d69702553270aa541ce927db904e7487d087a7cc72312'
  }
  default { throw "Unsupported architecture: $arch" }
}
Install-ChocolateyZipPackage -PackageName 'mvcommon' -Url $url -Checksum $checksum -ChecksumType 'sha256' -UnzipLocation $toolsDir
if (-not (Test-Path (Join-Path $toolsDir 'mvcommon.exe') -PathType Leaf)) {
  throw 'Expected executable missing from downloaded archive'
}

