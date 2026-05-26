# build.ps1
# Télécharge Maven localement si غير مثبت, ثم يبني المشروع.

$MavenVersion = '3.9.8'
$MavenDir = Join-Path $PSScriptRoot '.maven'
$MavenBin = Join-Path $MavenDir "apache-maven-$MavenVersion\bin\mvn.cmd"
$MavenZip = Join-Path $PSScriptRoot "apache-maven-$MavenVersion-bin.zip"

function Get-MavenCommand {
    if (Get-Command mvn -ErrorAction SilentlyContinue) {
        return 'mvn'
    }
    if (Test-Path $MavenBin) {
        return $MavenBin
    }
    return $null
}

$cmd = Get-MavenCommand
if (-not $cmd) {
    Write-Host "Maven non trouvé. Téléchargement de Maven $MavenVersion..."
    $url = "https://archive.apache.org/dist/maven/maven-3/$MavenVersion/binaries/apache-maven-$MavenVersion-bin.zip"
    if (-not (Test-Path $MavenZip)) {
        Invoke-WebRequest -Uri $url -OutFile $MavenZip -UseBasicParsing
    }
    if (Test-Path $MavenDir) {
        Remove-Item -LiteralPath $MavenDir -Recurse -Force
    }
    Expand-Archive -Path $MavenZip -DestinationPath $MavenDir -Force
    $cmd = (Resolve-Path $MavenBin).ProviderPath
}

Write-Host "Using Maven command: $cmd"
& "$cmd" clean package
if ($LASTEXITCODE -ne 0) {
    Write-Error "Build failed with exit code $LASTEXITCODE"
    exit $LASTEXITCODE
}
Write-Host "Build succeeded. WAR file is in target\jakarta-coefficient-app.war"
