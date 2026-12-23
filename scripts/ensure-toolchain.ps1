<#
.SYNOPSIS
    Ensures Eclipse Temurin JDK 21 LTS and Gradle are available for DisputeIQ builds.
.PARAMETER UserHome
    Base user directory where .jdks and .gradle are located. Defaults to $env:USERPROFILE.
.PARAMETER GradleVersion
    Gradle distribution version to install/verify. Defaults to "8.10.2".
.PARAMETER SeedGradleDir
    Optional local Gradle distribution directory to copy from before falling back to downloading.
#>
param(
    [string]$UserHome = $env:USERPROFILE,
    [string]$GradleVersion = "8.10.2",
    [string]$SeedGradleDir = ""
)

$ErrorActionPreference = "Stop"

if ([string]::IsNullOrWhiteSpace($UserHome)) {
    throw "UserHome is empty. Pass -UserHome or set USERPROFILE."
}
if ([string]::IsNullOrWhiteSpace($GradleVersion) -or $GradleVersion -notmatch '^[0-9]+(\.[0-9]+)*(-[A-Za-z0-9.]+)?$') {
    throw "Invalid GradleVersion '$GradleVersion'."
}

$JdkBaseDir = Join-Path $UserHome ".jdks"
$JdkTargetDir = Join-Path $JdkBaseDir "temurin-21"
$JavaExe = Join-Path $JdkTargetDir "bin\java.exe"

$GradleUserHome = Join-Path $UserHome ".gradle"
$GradleTargetDir = Join-Path $GradleUserHome "gradle-$GradleVersion"
$GradleBat = Join-Path $GradleTargetDir "bin\gradle.bat"

if (-not (Test-Path $JavaExe)) {
    Write-Host "Eclipse Temurin JDK 21 not found at $JdkTargetDir. Downloading from Adoptium API..."
    New-Item -ItemType Directory -Force -Path $JdkBaseDir | Out-Null

    $zipPath = Join-Path $env:TEMP "temurin21-win-x64.zip"
    $extractDir = Join-Path $env:TEMP "temurin21-extract"

    try {
        if (Test-Path $extractDir) { Remove-Item -Recurse -Force $extractDir }
        if (Test-Path $zipPath) { Remove-Item -Force $zipPath }

        $ProgressPreference = 'SilentlyContinue'
        $downloadUrl = "https://api.adoptium.net/v3/binary/latest/21/ga/windows/x64/jdk/hotspot/normal/eclipse"
        [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
        Invoke-WebRequest -Uri $downloadUrl -OutFile $zipPath -UseBasicParsing

        Write-Host "Extracting Temurin JDK 21..."
        Expand-Archive -Path $zipPath -DestinationPath $extractDir -Force
        $innerDir = Get-ChildItem -Path $extractDir -Directory | Select-Object -First 1
        if (-not $innerDir) { throw "Failed to locate extracted JDK directory inside $extractDir" }

        if (Test-Path $JdkTargetDir) { Remove-Item -Recurse -Force $JdkTargetDir }
        Move-Item -Path $innerDir.FullName -Destination $JdkTargetDir
    } finally {
        Remove-Item -Force $zipPath -ErrorAction SilentlyContinue
        Remove-Item -Recurse -Force $extractDir -ErrorAction SilentlyContinue
    }
} else {
    Write-Host "Eclipse Temurin JDK 21 already installed at $JdkTargetDir"
}

if (-not (Test-Path $GradleBat)) {
    New-Item -ItemType Directory -Force -Path $GradleUserHome | Out-Null
    if (-not [string]::IsNullOrWhiteSpace($SeedGradleDir) -and (Test-Path $SeedGradleDir)) {
        Write-Host "Installing Gradle $GradleVersion from seed directory $SeedGradleDir into $GradleTargetDir..."
        if (Test-Path $GradleTargetDir) { Remove-Item -Recurse -Force $GradleTargetDir }
        Copy-Item -Path $SeedGradleDir -Destination $GradleTargetDir -Recurse -Force
    } else {
        Write-Host "Gradle $GradleVersion not found at $GradleTargetDir. Downloading official distribution..."
        $gradleZipPath = Join-Path $env:TEMP "gradle-$GradleVersion-bin.zip"
        $gradleExtractDir = Join-Path $env:TEMP "gradle-$GradleVersion-extract"

        try {
            if (Test-Path $gradleExtractDir) { Remove-Item -Recurse -Force $gradleExtractDir }
            if (Test-Path $gradleZipPath) { Remove-Item -Force $gradleZipPath }

            $ProgressPreference = 'SilentlyContinue'
            $gradleUrl = "https://services.gradle.org/distributions/gradle-$GradleVersion-bin.zip"
            [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
            Invoke-WebRequest -Uri $gradleUrl -OutFile $gradleZipPath -UseBasicParsing

            Write-Host "Extracting Gradle $GradleVersion..."
            Expand-Archive -Path $gradleZipPath -DestinationPath $gradleExtractDir -Force
            $gradleInnerDir = Get-ChildItem -Path $gradleExtractDir -Directory | Select-Object -First 1
            if (-not $gradleInnerDir) { throw "Failed to locate extracted Gradle directory inside $gradleExtractDir" }

            if (Test-Path $GradleTargetDir) { Remove-Item -Recurse -Force $GradleTargetDir }
            Move-Item -Path $gradleInnerDir.FullName -Destination $GradleTargetDir
        } finally {
            Remove-Item -Force $gradleZipPath -ErrorAction SilentlyContinue
            Remove-Item -Recurse -Force $gradleExtractDir -ErrorAction SilentlyContinue
        }
    }

    if (-not (Test-Path $GradleBat)) {
        throw "Gradle $GradleVersion executable not found at $GradleBat after installation."
    }
} else {
    Write-Host "Gradle $GradleVersion already installed at $GradleTargetDir"
}

Write-Host "Verifying JDK 21:"
& $JavaExe -version
if ($LASTEXITCODE -ne 0) { throw "JDK verification failed with exit code $LASTEXITCODE" }

Write-Host "Verifying Gradle $GradleVersion with JAVA_HOME=$JdkTargetDir :"
$env:JAVA_HOME = $JdkTargetDir
& $GradleBat -version
if ($LASTEXITCODE -ne 0) { throw "Gradle verification failed with exit code $LASTEXITCODE" }
