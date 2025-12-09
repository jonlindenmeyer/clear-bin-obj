# Script to clean .obj and .bin files from C# projects
# Path: C:\GIT

$gitPath = "C:\GIT"

Write-Host "Starting cleanup of .obj and .bin files in: $gitPath" -ForegroundColor Green
Write-Host ""

# Search and remove bin and obj folders
$foldersToDelete = Get-ChildItem -Path $gitPath -Include "bin","obj" -Recurse -Directory -ErrorAction SilentlyContinue

$totalSize = 0
$folderCount = 0

foreach ($folder in $foldersToDelete) {
    try {
        # Calculate size before deleting
        $size = (Get-ChildItem -Path $folder.FullName -Recurse -File -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum
        $totalSize += $size
        
        Write-Host "Removing: $($folder.FullName)" -ForegroundColor Yellow
        Remove-Item -Path $folder.FullName -Recurse -Force -ErrorAction SilentlyContinue
        $folderCount++
    }
    catch {
        Write-Host "Error while removing: $($folder.FullName)" -ForegroundColor Red
    }
}

Write-Host ""
Write-Host "Cleanup completed!" -ForegroundColor Green
Write-Host "Folders removed: $folderCount" -ForegroundColor Cyan
Write-Host "Space freed: $([math]::Round($totalSize/1GB, 2)) GB" -ForegroundColor Cyan
Write-Host ""
Write-Host "Press any key to exit..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
