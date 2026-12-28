# Prints the main Claude account's weekly and 5-hour usage as percentages, e.g. "week 63 5h 39".
# Uses a tiny haiku call. The main account runs on the setup token in .claude-main (its plain
# login expired on 2026-12-18); the token is read at run time and never printed.
$cred = Join-Path $env:USERPROFILE '.claude-main\.credentials.json'
if (Test-Path $cred) {
    $env:CLAUDE_CODE_OAUTH_TOKEN = (Get-Content -Raw $cred | ConvertFrom-Json).claudeAiOauth.accessToken
} else {
    $env:CLAUDE_CODE_OAUTH_TOKEN = $null
}
$line = claude -p "reply ok" --model haiku --output-format stream-json --verbose 2>$null |
    Select-String '"rate_limit_event"' | Select-Object -First 1
if (-not $line) { "usage unknown"; exit 1 }
$w = ($line.Line | ConvertFrom-Json).rate_limit_info.unifiedWindows
$ist = [System.TimeZoneInfo]::ConvertTimeBySystemTimeZoneId([DateTime]::UtcNow, 'India Standard Time')
"week {0} 5h {1} time {2}" -f [math]::Round($w.seven_day.utilization * 100), [math]::Round($w.five_hour.utilization * 100), $ist.ToString('yyyy-MM-dd HH:mm')
