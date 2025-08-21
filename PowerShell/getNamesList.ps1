# invoke-restmethod for one page of data 
<#

Write-Host "`nFetching first 1 page of Pokémon with names only" -ForegroundColor Cyan

$nextUrl = "https://pokeapi.co/api/v2/pokemon?limit=20"




    Write-Host "`nFetching: $nextUrl" -ForegroundColor Yellow

        $response = Invoke-RestMethod -Uri $nextUrl -Method Get
         $i = 1
        foreach ($poke in $response.results) {
            $name = $poke.name
            Write-Host "`n$i.Name: $name" -ForegroundColor Green
           $i++
        }
#>

# invoke-restmethod for multiple pages of data

Write-Host "`nFetching first 3 pages of Pokémon with full details..." -ForegroundColor Cyan

$nextUrl = "https://pokeapi.co/api/v2/pokemon?limit=10"
$pageLimit = 3
$pageCount = 0

do {
    Write-Host "`nFetching: $nextUrl" -ForegroundColor Yellow

    try {
        $response = Invoke-RestMethod -Uri $nextUrl -Method Get

        foreach ($poke in $response.results) {
            $name = $poke.name
            Write-Host "`nName: $name" -ForegroundColor Green
           
        }

        $nextUrl = $response.next
        $pageCount++

    } catch {
        Write-Host "Error fetching list: $($_.Exception.Message)" -ForegroundColor Red
        break
    }

} while ($nextUrl -ne $null -and $pageCount -lt $pageLimit)

Write-Host "`n Finished fetching $pageCount pages of Pokémon." -ForegroundColor Cyan

