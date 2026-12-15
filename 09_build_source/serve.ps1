$root = 'C:\Users\szkubyb\OneDrive - Version 1\Desktop\Commercial Operations\Copilot for Sales\CfS Seller Intelligence App\08_preview'
$l = New-Object System.Net.HttpListener
$l.Prefixes.Add('http://localhost:8080/')
$l.Start()
while ($true) {
  $c = $l.GetContext()
  $name = $c.Request.Url.AbsolutePath.TrimStart('/')
  if ($name -eq '') { $name = 'seller_home.html' }
  $path = Join-Path $root $name
  if (Test-Path $path -PathType Leaf) {
    $bytes = [System.IO.File]::ReadAllBytes($path)
    $ct = switch ([System.IO.Path]::GetExtension($path)) { '.css' {'text/css'} '.html' {'text/html; charset=utf-8'} default {'application/octet-stream'} }
    $c.Response.ContentType = $ct
    $c.Response.OutputStream.Write($bytes, 0, $bytes.Length)
  } else { $c.Response.StatusCode = 404 }
  $c.Response.Close()
}
