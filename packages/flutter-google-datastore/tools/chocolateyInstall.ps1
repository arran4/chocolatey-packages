$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$arch = [System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture.ToString()
switch ($arch) {
  'X64' {
    $url = 'https://github.com/arran4/flutter_google_datastore/releases/download/v0.1.53/flutter_google_datastore-0.1.53-windows.zip'
    $checksum = '15e1feb90b6fbb1b4623a9d40688823e6465b4345f38a9f0e91f1b8c302816ea'
  }
  default { throw "Unsupported architecture: $arch" }
}
Install-ChocolateyZipPackage -PackageName 'flutter-google-datastore' -Url $url -Checksum $checksum -ChecksumType 'sha256' -UnzipLocation $toolsDir
if (-not (Test-Path (Join-Path $toolsDir 'flutter_google_datastore.exe') -PathType Leaf)) {
  throw 'Expected executable missing from downloaded archive'
}

