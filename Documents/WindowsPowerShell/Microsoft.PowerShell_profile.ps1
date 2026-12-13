oh-my-posh init pwsh --config "$env:USERPROFILE\.config\oh-my-posh\undecv.catppuccin.mocha.omp.json" | Invoke-Expression
fnm env --use-on-cd --shell powershell | Out-String | Invoke-Expression

Clear-Host

if (Get-Command fastfetch -ErrorAction SilentlyContinue) {
    fastfetch --config "$env:USERPROFILE\.config\fastfetch\config.jsonc"
}

if (Get-Command lsd -ErrorAction SilentlyContinue) {

    # Force override a built-in alias
    if (Get-Alias ls -ErrorAction SilentlyContinue) {
        Remove-Item alias:ls -Force
    }

    function ls { lsd @args }

    function la { lsd -a @args }
    function ll { lsd -lh @args }
    function lla { lsd -alh @args }
    function tree { lsd --tree @args }
    function lz { lsd -alhZ @args }

    Set-Alias l ll
    Set-Alias lt tree
    Set-Alias llz lz
}

if (Get-Command viddy -ErrorAction SilentlyContinue) {
    Set-Alias watch viddy
}
