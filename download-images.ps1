# PowerShell script to download all Unsplash images

$urls = @(
    @{url="https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=800&h=800&fit=crop"; name="p5.jpg"},
    @{url="https://images.unsplash.com/photo-1441974231531-c6227db76b6e?w=800&h=800&fit=crop"; name="p6.jpg"},
    @{url="https://images.unsplash.com/photo-1470071459604-3b5ec3a7fe05?w=800&h=800&fit=crop"; name="p7.jpg"},
    @{url="https://images.unsplash.com/photo-1472214103451-9374bd1c798e?w=800&h=800&fit=crop"; name="p8.jpg"},
    @{url="https://images.unsplash.com/photo-1426604966848-d7adac402bff?w=800&h=800&fit=crop"; name="g1.jpg"},
    @{url="https://images.unsplash.com/photo-1469474968028-56623f02e42e?w=800&h=800&fit=crop"; name="g2.jpg"},
    @{url="https://images.unsplash.com/photo-1475924156734-496f6cac6ec1?w=800&h=800&fit=crop"; name="g3.jpg"},
    @{url="https://images.unsplash.com/photo-1447752875215-b2761acb3c5d?w=800&h=800&fit=crop"; name="g4.jpg"},
    @{url="https://images.unsplash.com/photo-1465146344425-f00d5f5c8f07?w=800&h=800&fit=crop"; name="g5.jpg"},
    @{url="https://images.unsplash.com/photo-1501594907352-04cda38ebc29?w=800&h=800&fit=crop"; name="g6.jpg"},
    @{url="https://images.unsplash.com/photo-1518495973542-4542c06a5843?w=800&h=800&fit=crop"; name="g7.jpg"},
    @{url="https://images.unsplash.com/photo-1439066615861-d1af74d74000?w=800&h=800&fit=crop"; name="g8.jpg"},
    @{url="https://images.unsplash.com/photo-1511497584788-876760111969?w=800&h=800&fit=crop"; name="g9.jpg"},
    @{url="https://images.unsplash.com/photo-1542273917363-3b1817f69a2d?w=800&h=800&fit=crop"; name="g10.jpg"},
    @{url="https://images.unsplash.com/photo-1419242902214-272b3f66ee7a?w=800&h=800&fit=crop"; name="g11.jpg"},
    @{url="https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?w=800&h=800&fit=crop"; name="g12.jpg"},
    @{url="https://images.unsplash.com/photo-1418065460487-3e41a6c84dc5?w=800&h=800&fit=crop"; name="g13.jpg"},
    @{url="https://images.unsplash.com/photo-1500534314209-a25ddb2bd429?w=800&h=800&fit=crop"; name="g14.jpg"},
    @{url="https://images.unsplash.com/photo-1470252649378-9c29740c9fa8?w=800&h=800&fit=crop"; name="g15.jpg"}
)

# Create images directory if it doesn't exist
$imagesDir = "images"
if (-not (Test-Path $imagesDir)) {
    New-Item -ItemType Directory -Path $imagesDir
    Write-Host "Created images directory"
}

Write-Host "Starting download of $($urls.Count) images..."

foreach ($item in $urls) {
    $outputPath = Join-Path $imagesDir $item.name
    try {
        Write-Host "Downloading $($item.name)..."
        Invoke-WebRequest -Uri $item.url -OutFile $outputPath
        Write-Host "✓ Downloaded $($item.name)" -ForegroundColor Green
    }
    catch {
        Write-Host "✗ Failed to download $($item.name): $_" -ForegroundColor Red
    }
}

Write-Host "`nDownload complete! Check the 'images' folder." -ForegroundColor Cyan
