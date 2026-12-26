$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$arch = [System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture.ToString()
switch ($arch) {
  'X64' {
    $url = 'https://github.com/arran4/header/releases/download/v0.0.11/header_0.0.11_windows_amd64.zip'
    $checksum = 'b5bfc8b4983de4ab3604297dad0d25886ddd981590a9a06e8144042427d237db'
  }
  'Arm64' {
    $url = 'https://github.com/arran4/header/releases/download/v0.0.11/header_0.0.11_windows_arm64.zip'
    $checksum = 'c2d49f32280997d533bd91733818825518df8335fed08360eb5e3f8e785bf490'
  }
  default { throw "Unsupported architecture: $arch" }
}
Install-ChocolateyZipPackage -PackageName 'header' -Url $url -Checksum $checksum -ChecksumType 'sha256' -UnzipLocation $toolsDir
if (-not (Test-Path (Join-Path $toolsDir 'header.exe') -PathType Leaf)) {
  throw 'Expected executable missing from downloaded archive'
}

