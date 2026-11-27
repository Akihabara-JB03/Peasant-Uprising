# 1. バックアップを作成
$raw = [Environment]::GetEnvironmentVariable("Path", "User")
$raw | Out-File -FilePath "$env:USERPROFILE\Desktop\path_backup.txt" -Encoding utf8

# 2. 1件ずつ Y/N で確認しながら整理
$seen = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::OrdinalIgnoreCase)
$deletedCount = 0

$cleanList = foreach ($p in ($raw -split ';')) {
    $trimmed = $p.Trim()
    if ($trimmed -eq "") { continue }
    $normalized = if ($trimmed.Length -gt 3) { $trimmed.TrimEnd('\') } else { $trimmed }

    if (-not $seen.Add($normalized)) {
        $ans = Read-Host "重複発見: [$trimmed] を削除しますか？ (y/n)"
        if ($ans -eq "y") {
            Write-Host " -> 削除しました" -ForegroundColor Yellow
            $deletedCount++
            continue
        }
        Write-Host " -> 残しました" -ForegroundColor Cyan
    }
    $trimmed
}

# 3. 1つ以上削除した場合だけ環境変数へ保存
if ($deletedCount -gt 0) {
    $newPath = $cleanList -join ';'
    [Environment]::SetEnvironmentVariable("Path", $newPath, "User")
    Write-Host "合計 $deletedCount 件の重複を削除して保存しました！" -ForegroundColor Green
} else {
    Write-Host "削除は行われませんでした。"
}
