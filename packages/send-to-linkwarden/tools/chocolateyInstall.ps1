$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$arch = [System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture.ToString()
switch ($arch) {
  'X64' {
    $url = 'https://github.com/arran4/send_to_linkwarden/releases/download/v1.0.14/send_to_linkwarden-1.0.14+379-windows.zip'
    $checksum = '0948a777cf4b1d2bd7fc462bfea745f8d264277ce77f8695877c85ec92f4856e'
  }
  default { throw "Unsupported architecture: $arch" }
}
Install-ChocolateyZipPackage -PackageName 'send-to-linkwarden' -Url $url -Checksum $checksum -ChecksumType 'sha256' -UnzipLocation $toolsDir
if (-not (Test-Path (Join-Path $toolsDir 'send_to_linkwarden.exe') -PathType Leaf)) {
  throw 'Expected executable missing from downloaded archive'
}

