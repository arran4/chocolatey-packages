$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$arch = [System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture.ToString()
switch ($arch) {
  'X64' {
    $url = 'https://github.com/arran4/flutter_google_datastore/releases/download/v0.1.54/flutter_google_datastore-0.1.54-windows.zip'
    $checksum = 'ea837f9cecb429f7999af4d77a9b8004e342b8673e2acfcbd73bd1f927910be3'
  }
  default { throw "Unsupported architecture: $arch" }
}
Install-ChocolateyZipPackage -PackageName 'flutter-google-datastore' -Url $url -Checksum $checksum -ChecksumType 'sha256' -UnzipLocation $toolsDir
if (-not (Test-Path (Join-Path $toolsDir 'flutter_google_datastore.exe') -PathType Leaf)) {
  throw 'Expected executable missing from downloaded archive'
}

