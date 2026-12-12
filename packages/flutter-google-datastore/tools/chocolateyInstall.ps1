$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$arch = [System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture.ToString()
switch ($arch) {
  'X64' {
    $url = 'https://github.com/arran4/flutter_google_datastore/releases/download/v0.1.52/flutter_google_datastore-0.1.52-windows.zip'
    $checksum = 'f5608b2ac1637800262767e20b6eb0c7916cf1af2cf35336cd5db27d85d9c439'
  }
  default { throw "Unsupported architecture: $arch" }
}
Install-ChocolateyZipPackage -PackageName 'flutter-google-datastore' -Url $url -Checksum $checksum -ChecksumType 'sha256' -UnzipLocation $toolsDir
if (-not (Test-Path (Join-Path $toolsDir 'flutter_google_datastore.exe') -PathType Leaf)) {
  throw 'Expected executable missing from downloaded archive'
}

