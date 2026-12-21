[CmdletBinding()]
param([string]$OutputRoot='', [string]$SignedOriginal='')
$ErrorActionPreference='Stop'
[Console]::OutputEncoding=[Text.Encoding]::UTF8
$here=$PSScriptRoot
if(!$OutputRoot){$OutputRoot=Join-Path $here ('tmp\build-'+[Guid]::NewGuid().ToString('N').Substring(0,12))}
$out=[IO.Path]::GetFullPath($OutputRoot)
if(Test-Path -LiteralPath $out){throw 'Choose a new output directory; no existing output will be replaced.'}
$xelatex=(Get-Command xelatex.exe -CommandType Application | Select-Object -First 1).Source
$py=(Get-Command python -CommandType Application | Select-Object -First 1).Source
& $py -c "import pymupdf, pypdf"
if($LASTEXITCODE -ne 0){throw 'Install PyMuPDF and pypdf in the Python environment used to build.'}
[void][IO.Directory]::CreateDirectory($out)
$scratch=Join-Path $out 'information-page'
[void][IO.Directory]::CreateDirectory($scratch)
function Get-BookSha([string]$File) {
 $algo=[System.Security.Cryptography.SHA256]::Create()
 $S=[System.IO.File]::OpenRead($File)
 try { [BitConverter]::ToString($algo.ComputeHash($S)).Replace('-','').ToLowerInvariant() }
 finally {$S.Dispose();$algo.Dispose()}
}
$origHash='376de15bc7ef224107a4e6021ebc60347ce187bcd3e8f7ab30214df837ce99e0'
if($SignedOriginal) {
 $inputPdf=(Resolve-Path -LiteralPath $SignedOriginal).Path
 if((Get-BookSha $inputPdf) -ne $origHash){throw 'The explicit reference PDF must be the original 333-page v1.0.0 release.'}
} else {
 $baseDir=Join-Path $out 'compiled-book-before-information-page'
 & (Join-Path $here 'build-body.ps1') -OutputRoot $baseDir | Out-Null
 $inputPdf=Join-Path $baseDir 'control-printed-001-325.pdf'
}
if(!(Test-Path -LiteralPath $inputPdf -PathType Leaf)){throw 'Missing original book output.'}
$iHere=Join-Path $here 'information-page'
$old=$env:TEXINPUTS
$env:TEXINPUTS='.;'
Push-Location -LiteralPath $iHere
try{
  1..2 | ForEach-Object {
    $log=Join-Path $scratch "pass-$_.txt"
    & $xelatex -no-shell-escape -halt-on-error -interaction=nonstopmode -file-line-error -recorder "-output-directory=$scratch" book-info.tex *> $log
    if($LASTEXITCODE -ne 0){Get-Content -LiteralPath $log -Tail 20;throw "Information-page XeLaTeX pass $_ failed."}
  }
} finally {
  Pop-Location
  $env:TEXINPUTS=$old
}
$sheet=Join-Path $scratch 'book-info.pdf'
$book=Join-Path $out 'control-printed-001-325.pdf'
$sha=(Get-BookSha $inputPdf)
& $py -X utf8 (Join-Path $here 'tools\insert-book-information.py') --input $inputPdf --sheet $sheet --output $book --input-sha $sha --info-physical 333
if($LASTEXITCODE -ne 0){throw 'The validated information leaf could not be inserted without changing the old page labels and objects.'}
