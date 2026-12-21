[CmdletBinding()]
param([string]$OutputRoot='')
$ErrorActionPreference='Stop'
[Console]::OutputEncoding=[Text.Encoding]::UTF8
$here=$PSScriptRoot
$src=(Resolve-Path -LiteralPath (Join-Path $here 'latex')).Path
if(!$OutputRoot){$OutputRoot=Join-Path $here ('tmp\build-'+[Guid]::NewGuid().ToString('N').Substring(0,12))}
$out=[IO.Path]::GetFullPath($OutputRoot)
if(Test-Path -LiteralPath $out){throw 'Choose an empty new output directory to avoid replacing a verified PDF.'}
[void][IO.Directory]::CreateDirectory($out)
$exe=(Get-Command xelatex.exe -CommandType Application | Select-Object -First 1).Source
if(!$exe){throw 'Install XeLaTeX (TeX Live) and the document fonts first.'}
$old=$env:TEXINPUTS
$oldGlyph=$env:TEXFONTMAPS
$env:TEXINPUTS='.;'
Push-Location -LiteralPath $src
try {
 . (Join-Path $here 'tools\control-cmex-unicode.ps1')
 $map=New-ControlCMEXUnicodeMap -OutputDirectory $out
 $env:TEXFONTMAPS=(Split-Path -Parent $map)+';'+$oldGlyph
  1..3 | ForEach-Object {
    $pass=$_
    $log=Join-Path $out "pass-$pass.txt"
    & $exe -no-shell-escape -halt-on-error -interaction=nonstopmode -file-line-error -recorder "-output-directory=$out" '-jobname=control-printed-001-325' main.tex *> $log
    if($LASTEXITCODE -ne 0) {Get-Content -LiteralPath $log -Tail 25; throw "XeLaTeX pass $pass failed."}
  }
  $book=Join-Path $out 'control-printed-001-325.pdf'
  if(!(Test-Path -LiteralPath $book -PathType Leaf)){throw 'No compiled PDF.'}
  $body=(Get-Item -LiteralPath $book).FullName
  $hasher=[System.Security.Cryptography.SHA256]::Create()
  $stream=[IO.File]::OpenRead($body)
  try { $digest=[BitConverter]::ToString($hasher.ComputeHash($stream)).Replace('-','').ToLowerInvariant() }
  finally { $stream.Dispose(); $hasher.Dispose() }
  [ordered]@{pdf=$body;sha256=$digest;output_root=$out} | ConvertTo-Json -Compress
} finally {
  Pop-Location
  $env:TEXINPUTS=$old
  $env:TEXFONTMAPS=$oldGlyph
}
