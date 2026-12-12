$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$arch = [System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture.ToString()
switch ($arch) {
  'X64' {
    $url = 'https://github.com/arran4/mlocate_explorer/releases/download/v1.0.9/mlocate_explorer-windows.zip'
    $checksum = '1d500eedbf135e5ad67451e7e6bc6279520827b68b7954a3b6d945685bc8c450'
  }
  default { throw "Unsupported architecture: $arch" }
}
Install-ChocolateyZipPackage -PackageName 'mlocate-explorer' -Url $url -Checksum $checksum -ChecksumType 'sha256' -UnzipLocation $toolsDir
if (-not (Test-Path (Join-Path $toolsDir 'mlocate_explorer.exe') -PathType Leaf)) {
  throw 'Expected executable missing from downloaded archive'
}

