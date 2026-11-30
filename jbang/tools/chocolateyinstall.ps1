# Generated with JReleaser 1.28.0-SNAPSHOT at 2026-11-30T19:56:29.704202772Z
$tools = Split-Path $MyInvocation.MyCommand.Definition
$package = Split-Path $tools
$app_home = Join-Path $package 'jbang-0.144.0'
$app_exe = Join-Path $app_home 'bin/jbang.cmd'

Install-ChocolateyZipPackage `
    -PackageName 'jbang' `
    -Url 'https://github.com/jbangdev/jbang/releases/download/v0.144.0/jbang-0.144.0.zip' `
    -Checksum 'ca9127317a02fc5e75a41aec27e7aa5904a0b13d2e284d75d28b85c745c1b6a3' `
    -ChecksumType 'sha256' `
    -UnzipLocation $package

Install-BinFile -Name 'jbang' -Path $app_exe
