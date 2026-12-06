Search for `Set-PoshTheme`

Read 
Completed with input: {
  "path": "C:\\Users\\hdoug\\PowerShell\\ProfileScripts\\Prompt.ps1"
}

Edit 

I found three likely causes in `Prompt.ps1` and fixed them. I haven't opened a new session to try tab completion, so that part is untested.

1. **Trimmed names:** Theme files are named like `atomic.omp.json`. The completer called `GetFileNameWithoutExtension` on `BaseName`, which had already lost `.json`, so it also cut off `.omp`. That gave you `atomic`, which doesn't match the file name. It now strips `.omp.json` or `.json` from the file name.
2. **Variable typo:** `Set-PoshTheme` built `$themePathValue` but tested `$themesPathValue`. The path check was therefore always empty, and the function would throw "not found" or misbehave. I fixed the name. The function now also tries `$Name.omp.json` if the bare name isn't found.
3. **Unset variable:** The completer reads `$env:POSH_THEMES_PATH`. If that is empty, there is nothing to complete. It now returns early in that case. Your profile also uses `$ProfileConfig.ThemesPath` first, so completion won't list those themes. Tell me if you want it to look there too.

Open a new session, or dot-source the profile, to pick up the change.

[Prompt.ps1](https://github.com/hdouglassjr/PowerShell/blob/b724faea9706b875b21d261bc5221b9d4b35fa7c/ProfileScripts/Prompt.ps1)