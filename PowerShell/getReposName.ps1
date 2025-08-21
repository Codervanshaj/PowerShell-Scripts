
# 1. Ask for basic info
Write-Host "`nAzure DevOps Repository Lister" -ForegroundColor Cyan
$org = Read-Host "Enter your organization name (e.g. 'mycompany')"
$project = Read-Host "Enter project name"
$pat = Read-Host "Enter PAT token" 

# 2. Prepare the request
#$patPlain = [System.Net.NetworkCredential]::new("", $pat).Password
$header = @{
    Authorization = "Basic " + [Convert]::ToBase64String(
        [Text.Encoding]::ASCII.GetBytes(":$pat")
    )
}
$url = "https://dev.azure.com/$org/$project/_apis/git/repositories?api-version=7.1"

# 3. Get and show repos
try {
    Write-Host "`nLoading repositories..." -ForegroundColor Yellow
    $result = Invoke-RestMethod -Uri $url -Headers $header
    
    Write-Host "`nREPOSITORIES FOUND:" -ForegroundColor Green
    Write-Host "-------------------"
    
    $number = 1
    foreach ($repo in $result.value) {
        Write-Host "$number. $($repo.name)"
        $number++
    }
    
    Write-Host "`nTOTAL: $($result.count) repositories" -ForegroundColor Cyan
}
catch {
    Write-Host "`nERROR!" -ForegroundColor Red
    Write-Host "Check your:"
    Write-Host "- Organization name"
    Write-Host "- Project name"
    Write-Host "- PAT token permissions"
    Write-Host "`nFull error: $($_.Exception.Message)"
}