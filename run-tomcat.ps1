# run-tomcat.ps1
# Télécharge Apache Tomcat 10 localement, déploie le WAR, puis démarre le serveur.

$TomcatVersion = '10.1.12'
$TomcatDir = Join-Path $PSScriptRoot '.tomcat'
$TomcatZip = Join-Path $PSScriptRoot "apache-tomcat-$TomcatVersion.zip"
$TomcatHome = Join-Path $TomcatDir "apache-tomcat-$TomcatVersion"
$WarFile = Join-Path $PSScriptRoot 'target\jakarta-coefficient-app.war'
$ShutdownPort = 8006
$HttpPort = 8081

if (-not (Test-Path $WarFile)) {
    Write-Error "WAR file not found: $WarFile. Run .\build.ps1 first."
    exit 1
}

if (-not (Test-Path $TomcatHome)) {
    Write-Host "Téléchargement Apache Tomcat $TomcatVersion..."
    $url = "https://archive.apache.org/dist/tomcat/tomcat-10/v$TomcatVersion/bin/apache-tomcat-$TomcatVersion.zip"
    if (-not (Test-Path $TomcatZip)) {
        Invoke-WebRequest -Uri $url -OutFile $TomcatZip -UseBasicParsing
    }
    if (Test-Path $TomcatDir) {
        Remove-Item -LiteralPath $TomcatDir -Recurse -Force
    }
    Expand-Archive -Path $TomcatZip -DestinationPath $TomcatDir -Force
}

$ServerXml = Join-Path $TomcatHome 'conf\server.xml'
if (Test-Path $ServerXml) {
    (Get-Content $ServerXml) |
        ForEach-Object {
            $line = $_
            if ($line -like '*port="8005"*') {
                $line = $line.Replace('port="8005"', "port=""$ShutdownPort""")
            }
            if ($line -like '*port="8080"*') {
                $line = $line.Replace('port="8080"', "port=""$HttpPort""")
            }
            $line
        } | Set-Content $ServerXml
}

$DeployDir = Join-Path $TomcatHome 'webapps'
$TargetWar = Join-Path $DeployDir 'jakarta-coefficient-app.war'
Write-Host "Déploiement du WAR vers $TargetWar"
Copy-Item -Path $WarFile -Destination $TargetWar -Force

$Startup = Join-Path $TomcatHome 'bin\startup.bat'
Write-Host "Démarrage de Tomcat depuis $Startup"
$env:CATALINA_HOME = $TomcatHome
$env:JAVA_HOME = 'C:\Program Files\Java\jdk-17'
$env:JRE_HOME = $env:JAVA_HOME
& "$Startup"

Write-Host "Tomcat started. Open your browser at:"
Write-Host ("http://localhost:{0}/jakarta-coefficient-app/" -f $HttpPort)
Write-Host ("http://localhost:{0}/jakarta-coefficient-app/coefficient" -f $HttpPort)
