$RepoUrl = if ($env:AWESOME_GROK_BUILD_REPO) { $env:AWESOME_GROK_BUILD_REPO } else { "https://github.com/DominikTobureto/awesome-grok-build.git" }
$CacheDir = if ($env:AWESOME_GROK_BUILD_CACHE) { $env:AWESOME_GROK_BUILD_CACHE } else { Join-Path $env:TEMP "awesome-grok-build" }

Remove-Item -Recurse -Force $CacheDir -ErrorAction SilentlyContinue
git clone --depth 1 $RepoUrl $CacheDir
New-Item -ItemType Directory -Force .grok | Out-Null
Copy-Item -Recurse -Force (Join-Path $CacheDir ".grok\skills") ".grok\"
Write-Host "Installed skills into .grok/skills from $RepoUrl"