$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$arch = [System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture.ToString()
switch ($arch) {
  'X64' {
    $url = 'https://github.com/arran4/mlocate_explorer/releases/download/v1.0.8/mlocate_explorer-windows.zip'
    $checksum = 'e0b8546c1bc0471ec962f5c8b990e0bfeede8d4936d9331dca05f1139779fd3e'
  }
  default { throw "Unsupported architecture: $arch" }
}
Install-ChocolateyZipPackage -PackageName 'mlocate-explorer' -Url $url -Checksum $checksum -ChecksumType 'sha256' -UnzipLocation $toolsDir
if (-not (Test-Path (Join-Path $toolsDir 'mlocate_explorer.exe') -PathType Leaf)) {
  throw 'Expected executable missing from downloaded archive'
}

