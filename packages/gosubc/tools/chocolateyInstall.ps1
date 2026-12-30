$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$arch = [System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture.ToString()
switch ($arch) {
  'X64' {
    $url = 'https://github.com/arran4/go-subcommand/releases/download/v0.0.39/gosubc_0.0.39_windows_amd64.zip'
    $checksum = '0423f12339f580b914af1b4412e64c1b95f64dfd48271dbfa0a9fefac88bcd06'
  }
  'Arm64' {
    $url = 'https://github.com/arran4/go-subcommand/releases/download/v0.0.39/gosubc_0.0.39_windows_arm64.zip'
    $checksum = '3b567ee4440fe0061e592b63f82ddc223a8e31a7b75edc7c0b2a4bc1ca67432a'
  }
  default { throw "Unsupported architecture: $arch" }
}
Install-ChocolateyZipPackage -PackageName 'gosubc' -Url $url -Checksum $checksum -ChecksumType 'sha256' -UnzipLocation $toolsDir
if (-not (Test-Path (Join-Path $toolsDir 'gosubc.exe') -PathType Leaf)) {
  throw 'Expected executable missing from downloaded archive'
}

