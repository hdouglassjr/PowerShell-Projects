@(                                                                                                      ┃
     '# PowerShell about topics'                                                                           ┃
     ''                                                                                                    ┃
     foreach ($topic in Get-Help about_posh-git) {                                                                ┃
       "## $($topic.Name)"                                                                                 ┃
       ''                                                                                                  ┃
       '```text'                                                                                           ┃
       (Get-Help $topic.Name -Full | Out-String -Width 200).TrimEnd()                                      ┃
       '```'                                                                                               ┃
       ''                                                                                                  │
     }                                                                                                     │
   ) | Set-Content .\about_posh-git.md