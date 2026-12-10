$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"

$xargs = @{
    'PackageName'    = "flux"
    'UnzipLocation'  = $(Split-Path -Parent $MyInvocation.MyCommand.Definition)
    'Url'            = "https://github.com/fluxcd/flux2/releases/download/v2.10.2/flux_2.10.2_windows_386.zip"
    'Url64Bit'       = "https://github.com/fluxcd/flux2/releases/download/v2.10.2/flux_2.10.2_windows_amd64.zip"
    'Checksum'       = "778B70A1617B3FD21DE9B3E9D46076D638483E68C1BE5B8EBB45D0463F003E90"
    'Checksum64'     = "8E2FDF1FA83045FC0FDA14EA0CBB22F335C56EF42713C147B45EE8E76817775F"
    'ChecksumType'   = "SHA256"
    'ChecksumType64' = "SHA256"
}

Install-ChocolateyZipPackage @xargs
