@echo off
if "%~1"=="clean" goto clean

echo Temp Cleaner - Created by AK
echo.

:: A second copy of this script cleans in the background while a pixel-art face whistles, then grins.
:: If PowerShell is unavailable, it cleans without the animation.
set "self=%~f0"
powershell -NoProfile -Command ^
 "$job = Start-Process -FilePath $env:self -ArgumentList clean -NoNewWindow -PassThru -ErrorAction Stop;" ^
 "$e = [string][char]27; $note = $e + '[96m' + [char]0x266A; $up = [char]0x2580; $down = [char]0x2584;" ^
 "$color = @{ Y = '255;204;51'; K = '70;45;20'; W = '255;255;255'; R = '225;70;80' };" ^
 "$open  = @{ 4 = '...KK....KK...';  5 = '...KK....KK...' };" ^
 "$happy = @{ 4 = '....K....K....';  5 = '...K.K..K.K...' };" ^
 "$wink  = @{ 4 = '...KK.........';  5 = '...KK...KKK...' };" ^
 "$hush  = @{ 9 = '........K.....' };" ^
 "$blow  = @{ 9 = '.......KK.....'; 10 = '.......KK.....' };" ^
 "$smile = @{ 8 = '...K......K...';  9 = '....K....K....'; 10 = '.....KKKK.....' };" ^
 "$grin  = @{ 8 = '...KKKKKKKK...';  9 = '...KWWWWWWK...'; 10 = '....KRRRRK....'; 11 = '.....KKKK.....' };" ^
 "function Pixel($x, $y, $face) {" ^
 "  $row = $face[$y]; if ($row -and $row[$x] -ne '.') { return $color[[string]$row[$x]] };" ^
 "  if (($x - 6.5) * ($x - 6.5) + ($y - 6.5) * ($y - 6.5) -le 50) { $color['Y'] } };" ^
 "function Draw($face, $side) {" ^
 "  $out = $e + '[?25l';" ^
 "  foreach ($r in 0..7) {" ^
 "    foreach ($x in 0..13) {" ^
 "      $t = Pixel $x (2 * $r) $face; $b = Pixel $x (2 * $r + 1) $face;" ^
 "      if ($t -and $b) { $out += $e + '[38;2;' + $t + ';48;2;' + $b + 'm' + $up }" ^
 "      elseif ($t) { $out += $e + '[0;38;2;' + $t + 'm' + $up }" ^
 "      elseif ($b) { $out += $e + '[0;38;2;' + $b + 'm' + $down }" ^
 "      else { $out += $e + '[0m ' } };" ^
 "    $out += $e + '[0m   ' + $side[$r] + $e + '[0m' + $e + '[K' + [Environment]::NewLine };" ^
 "  Write-Host -NoNewline ($out + $e + '[8A') };" ^
 "$n = 0;" ^
 "do {" ^
 "  $side = @('') * 8; $side[6] = 'Cleaning temp files...';" ^
 "  foreach ($k in 0, 2) { $p = ($n + $k) %% 5; $side[4 - $p] = ' ' * (2 * $p) + $note };" ^
 "  if ($n %% 2) { Draw ($open + $hush) $side } else { Draw ($open + $blow) $side };" ^
 "  $n++; Start-Sleep -Milliseconds 100" ^
 "} until ($job.HasExited -and $n -ge 5);" ^
 "$side = @('') * 8; $text = 'All temp files are cleaned!';" ^
 "for ($i = 3; $i -le $text.Length; $i += 3) {" ^
 "  $side[3] = $e + '[92m' + $text.Substring(0, $i);" ^
 "  if ($i -lt 9) { Draw ($open + $smile) $side } else { Draw ($happy + $grin) $side };" ^
 "  Start-Sleep -Milliseconds 25 };" ^
 "Start-Sleep -Milliseconds 200; Draw ($wink + $grin) $side;" ^
 "Start-Sleep -Milliseconds 250; Draw ($happy + $grin) $side;" ^
 "Start-Sleep -Milliseconds 700; Write-Host ($e + '[8B' + $e + '[?25h')" ^
 || (call :clean & echo Done cleaning temp files.)
exit /b

:clean
:: Clean user temp folder (%temp%)
del /q /f /s "%temp%\*.*" >nul 2>&1
for /d %%x in ("%temp%\*") do rd /s /q "%%x" >nul 2>&1

:: Clean Windows temp folder (requires admin)
del /q /f /s "C:\Windows\Temp\*.*" >nul 2>&1
for /d %%x in ("C:\Windows\Temp\*") do rd /s /q "%%x" >nul 2>&1
