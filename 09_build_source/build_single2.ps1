$ErrorActionPreference = 'Stop'
$proj = "C:\Users\szkubyb\OneDrive - Version 1\Desktop\Commercial Operations\Copilot for Sales\CfS Seller Intelligence App\08_preview"
$scratch = Split-Path -Parent $MyInvocation.MyCommand.Path
$css = (Get-Content -LiteralPath (Join-Path $proj 'styles.css') -Raw -Encoding utf8) + "`n" + (Get-Content -LiteralPath (Join-Path $scratch 'extra.css') -Raw -Encoding utf8)
$shared = Get-Content -LiteralPath (Join-Path $scratch 'shared2.js') -Raw -Encoding utf8

$pageIds = @('seller_home', 'notifications', 'meetings', 'pipeline', 'renewals', 'accounts', 'team', 'insights_private', 'insights_financial', 'insights_ireland', 'insights_uk', 'settings')

$sections = ''
foreach ($id in $pageIds) {
  $src = Get-Content -LiteralPath (Join-Path $proj "$id.html") -Raw -Encoding utf8
  $start = $src.IndexOf('<div class="app">')
  $end = $src.LastIndexOf('</body>')
  $inner = $src.Substring($start, $end - $start)
  $inner = [regex]::Replace($inner, '<script>[\s\S]*?</script>', '')
  $inner = [regex]::Replace($inner, 'href="([a-z_]+)\.html"', 'href="#$1"')
  $inner = $inner.Replace('href="#"', 'href="#top"')
  $sections += "<section class=""screen"" id=""$id"" hidden>`n$inner`n</section>`n"
}

$ids = ($pageIds | ForEach-Object { "'$_'" }) -join ','

$html = @"
<!doctype html>
<html lang="en-GB">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Seller Intelligence prototype</title>
<style>
$css
.screen[hidden] { display: none; }
</style>
</head>
<body>
$sections
<script>
$shared
</script>
<script>
(function () {
  var order = [$ids];
  var sections = {};
  order.forEach(function (id) { sections[id] = document.getElementById(id); });
  function current() {
    var i = order.indexOf((location.hash || '').replace('#', ''));
    return i === -1 ? 0 : i;
  }
  function show(i) {
    var id = order[(i + order.length) % order.length];
    order.forEach(function (k) { sections[k].hidden = (k !== id); });
    window.scrollTo(0, 0);
    setTimeout(function () { window.scrollTo(0, 0); }, 0);
    if (location.hash !== '#' + id) history.replaceState(null, '', '#' + id);
  }
  document.addEventListener('click', function (e) {
    var a = e.target.closest('a[href^="#"]');
    if (!a) return;
    var id = a.getAttribute('href').replace('#', '');
    if (order.indexOf(id) !== -1) { e.preventDefault(); show(order.indexOf(id)); }
    else if (id === 'top') { e.preventDefault(); }
  });
  document.addEventListener('keydown', function (e) {
    if (e.key === 'ArrowRight') show(current() + 1);
    if (e.key === 'ArrowLeft') show(current() - 1);
  });
  window.addEventListener('hashchange', function () { show(current()); });
  show(current());
})();
</script>
</body>
</html>
"@

Set-Content -LiteralPath (Join-Path $proj 'index.html') -Value $html -Encoding utf8
"index.html written: " + (Get-Item (Join-Path $proj 'index.html')).Length + " bytes"


