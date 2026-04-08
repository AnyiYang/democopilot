# 查找 C 盘下最占空间的 5 个文件
Get-ChildItem -Path C:\ -Recurse -File -ErrorAction SilentlyContinue |
    Sort-Object -Property Length -Descending |
    Select-Object -First 5 |
    ForEach-Object {
        [PSCustomObject]@{
            FilePath = $_.FullName
            SizeMB   = [math]::Round($_.Length / 1MB, 2)
            SizeGB   = [math]::Round($_.Length / 1GB, 2)
        }
    } |
    Format-Table -AutoSize
