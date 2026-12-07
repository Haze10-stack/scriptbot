# ─────────────────────────────────────────
#  Change this number to the question you want
# ─────────────────────────────────────────
$questionNumber = 1
# ─────────────────────────────────────────

$baseUrl = "https://raw.githubusercontent.com/Haze10-stack/Ai-test/main/my-questions/questions"
$url = "$baseUrl/$questionNumber.md"
$outputFile = "$questionNumber.md"

Write-Host "Fetching question $questionNumber..." -ForegroundColor Cyan

try {
    Invoke-WebRequest -Uri $url -OutFile $outputFile -ErrorAction Stop
    Write-Host "✅ $outputFile saved in current folder!" -ForegroundColor Green
} catch {
    Write-Host "❌ Failed to fetch question $questionNumber. Make sure the file exists in the repo." -ForegroundColor Red
}
