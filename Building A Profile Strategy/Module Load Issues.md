# Module Load Issues

When reloading it is producing this warning and fails to load the prompt.ps1 file:
WARNING: Failed to load profile script 'Prompt.ps1': A positional parameter cannot be found that accepts argument:

   param($commandName, $parameterName, $wordToComplete)

```powershell
if (-not $env:POSH_THEMES_PATH) { return }
Get-ChildItem $env:POSH_THEMES_PATH -Filter *.json -File |
ForEach-Object {
    $name = $_.Name -replace '\.omp\.json$|\.json$', ''

    if ($name -like "$wordToComplete*") {
        [System.Management.Automation.CompletionResult]::new(
            $name,
            $name,
            'ParameterValue',
            $name
        )
    }
}
```
Fixed in `Prompt.ps1`. I haven't reloaded the profile to confirm.

In Windows PowerShell 5.1, `Register-ArgumentCompleter` doesn't accept the script block as a positional argument. PowerShell 7 does, which is why the call only failed in 5.1. I changed the call to pass it by name as `-ScriptBlock {…}`, which works in both versions.
