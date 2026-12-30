$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$arch = [System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture.ToString()
switch ($arch) {
  'X64' {
    $url = 'https://github.com/arran4/g2/releases/download/v0.0.117/g2_0.0.117_windows_amd64.zip'
    $checksum = '20d36485435761abed666943f7612fcb4f875ef46f693771d599b8e753169f25'
  }
  'Arm64' {
    $url = 'https://github.com/arran4/g2/releases/download/v0.0.117/g2_0.0.117_windows_arm64.zip'
    $checksum = 'd9be409c736c1f23d3270ce96e62561641a2b376795ccf50082184a6a4632a26'
  }
  default { throw "Unsupported architecture: $arch" }
}
Install-ChocolateyZipPackage -PackageName 'g2' -Url $url -Checksum $checksum -ChecksumType 'sha256' -UnzipLocation $toolsDir
if (-not (Test-Path (Join-Path $toolsDir 'g2.exe') -PathType Leaf)) {
  throw 'Expected executable missing from downloaded archive'
}

