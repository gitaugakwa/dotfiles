
function tfFunc {
    param (
        [Parameter(ValueFromRemainingArguments = $true)]
        [string[]]$Args
    )

    $arguments = $Args -join ' '
    Write-Host "Executing 'dotenv -- 'terraform $arguments''"

    $command = "dotenv -- 'terraform $arguments'"
    Invoke-Expression -Command $command
}

Set-Alias -Name tf -Value tfFunc

(&mise activate pwsh) | Out-String | Invoke-Expression

# Invoke-Expression (& oh-my-posh init pwsh --config "$env:POSH_THEMES_PATH\zen.omp.json")

Invoke-Expression (& { (zoxide init --cmd cd powershell | Out-String) })
