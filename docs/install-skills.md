# Install Skills

Copy the starter-kit skills into any project. Run these from your **target project root**, not from inside this repo.

## One-command install

### macOS / Linux / WSL

```bash
rm -rf /tmp/awesome-grok-build
git clone --depth 1 https://github.com/DominikTobureto/awesome-grok-build.git /tmp/awesome-grok-build
mkdir -p .grok
cp -R /tmp/awesome-grok-build/.grok/skills .grok/
```

### Windows PowerShell

```powershell
Remove-Item -Recurse -Force "$env:TEMP\awesome-grok-build" -ErrorAction SilentlyContinue
git clone --depth 1 https://github.com/DominikTobureto/awesome-grok-build.git "$env:TEMP\awesome-grok-build"
New-Item -ItemType Directory -Force .grok
Copy-Item -Recurse -Force "$env:TEMP\awesome-grok-build\.grok\skills" ".grok\"
```

## Script install

From your project root, using a local clone of this repo:

```bash
./path/to/awesome-grok-build/scripts/install-skills.sh
```

Windows PowerShell:

```powershell
.\path\to\awesome-grok-build\scripts\install-skills.ps1
```

## Manual copy

Pick individual skills or copy the whole directory:

```bash
mkdir -p .grok/skills
cp -R /path/to/awesome-grok-build/.grok/skills/repo-health-check .grok/skills/
```

## Verify discovery

```bash
grok inspect
```

Confirm Grok lists the copied skills under the project scope.

## Next steps

- Choose an [`AGENTS.md` template](../templates/README.md).
- Add a [`.grokignore` template](../templates/grokignore.default).
- See the full [workflow setup guide](grok-build-workflow-setup.md).