param(
    [Parameter(ValueFromRemainingArguments = $true)]
    [string[]]$ToolArguments
)

& wsl.exe --distribution Ubuntu-24.04 --exec /usr/local/bin/coffee-engineering @ToolArguments
exit $LASTEXITCODE
