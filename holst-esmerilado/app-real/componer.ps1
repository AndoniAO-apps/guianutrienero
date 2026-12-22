# Láminas de la app real con Holst, a partir de capturas ya guardadas (no abre navegador).
# Uso: & componer.ps1 [-Capturas <carpeta con final/ y final-3x/>]   -> lamina-*.png en esta carpeta
param([string]$Capturas)
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName PresentationFramework, PresentationCore, WindowsBase

$raiz = (Resolve-Path (Join-Path $PSScriptRoot '..\..\..')).Path
if (-not $Capturas) { $Capturas = Join-Path $raiz 'integracion\andoni-cristal\validacion\holst02' }

# Fuentes estáticas a una ruta sin comas (WPF parte las familias por comas)
$fdir = Join-Path $env:TEMP 'holst-laminas-fuentes'
New-Item -ItemType Directory -Force $fdir | Out-Null
foreach ($f in '24pt-Regular', '24pt-Medium', '24pt-SemiBold', '72pt-Regular', '72pt-Light') {
  $o = Join-Path $fdir "GoogleSansFlex_$f.ttf"
  if (-not (Test-Path $o)) { Copy-Item (Join-Path $raiz "Google_Sans_Flex,Inter,Nunito\Google_Sans_Flex\static\GoogleSansFlex_$f.ttf") $o }
}
$base = ([Uri]($fdir + '\')).AbsoluteUri
$F = "$base#Google Sans Flex 24pt 24pt"
$FT = "$base#Google Sans Flex 72pt 72pt"

function Uri-De([string]$p) { if (-not (Test-Path $p)) { throw "Falta la captura $p" }; ([Uri]$p).AbsoluteUri }

function Telefono([string]$img, [string]$nombre, [string]$nota, [int]$gap) {
  $u = Uri-De $img
  $n = if ($nota) { "<TextBlock Text=`"$nota`" FontSize=`"15`" Foreground=`"#4A625D`" Margin=`"10,4,10,0`" TextWrapping=`"Wrap`" LineHeight=`"21`"/>" } else { '' }
@"
<StackPanel Width="404" Margin="0,0,$gap,0">
  <Grid Width="404" Height="858">
    <Border CornerRadius="61" Background="#0B1110"><Border.Effect><DropShadowEffect BlurRadius="70" ShadowDepth="34" Direction="270" Opacity="0.40" Color="#12261F"/></Border.Effect></Border>
    <Border CornerRadius="61"><Border.Background><LinearGradientBrush StartPoint="0,0" EndPoint="1,1"><GradientStop Color="#33403D" Offset="0"/><GradientStop Color="#0B1110" Offset="0.38"/><GradientStop Color="#1E2826" Offset="1"/></LinearGradientBrush></Border.Background></Border>
    <Border Margin="7" CornerRadius="54"><Border.Background><ImageBrush ImageSource="$u" Stretch="Fill" RenderOptions.BitmapScalingMode="HighQuality"/></Border.Background></Border>
  </Grid>
  <TextBlock Text="$nombre" FontSize="20" FontWeight="SemiBold" Foreground="#1B302C" Margin="10,20,10,0"/>
  $n
</StackPanel>
"@
}

function Paleta {
  $t = @(@('#2F5A55', '#FAF6F0'), @('#4D7A73', '#FAF6F0'), @('#6F9B90', '#14302B'), @('#9EC2B3', '#14302B'), @('#CFD8C4', '#2C4540'), @('#E8DDCF', '#4A5A55'), @('#FAF6F0', '#5A6A65'))
  $x = ''
  for ($i = 0; $i -lt $t.Count; $i++) {
    $m = if ($i) { '-20,0,0,0' } else { '0' }
    $w = if ($i -eq $t.Count - 1) { 80 } else { 60 }
    $x += "<Grid Width=`"80`" Height=`"132`" Margin=`"$m`"><Border CornerRadius=`"40`" Background=`"$($t[$i][0])`"><Border.Effect><DropShadowEffect BlurRadius=`"16`" ShadowDepth=`"5`" Direction=`"180`" Opacity=`"0.28`" Color=`"#1E322E`"/></Border.Effect></Border><Border CornerRadius=`"40`" Background=`"$($t[$i][0])`"/><TextBlock Text=`"$($t[$i][0])`" Width=`"$w`" HorizontalAlignment=`"Left`" VerticalAlignment=`"Bottom`" TextAlignment=`"Center`" Margin=`"0,0,0,16`" FontSize=`"11`" FontWeight=`"SemiBold`" Foreground=`"$($t[$i][1])`"/></Grid>"
  }
  "<StackPanel Orientation=`"Horizontal`" HorizontalAlignment=`"Right`" VerticalAlignment=`"Bottom`">$x</StackPanel>"
}

function Rotulo([string]$modo, [string]$margen) {
  $b = if ($modo -eq 'noche') { '#0B1514' } else { '#E8DDCF' }
  "<StackPanel Orientation=`"Horizontal`" Margin=`"$margen`"><Ellipse Width=`"14`" Height=`"14`" VerticalAlignment=`"Center`"><Ellipse.Fill><LinearGradientBrush StartPoint=`"0,0`" EndPoint=`"0,1`"><GradientStop Color=`"#4D7A73`" Offset=`"0`"/><GradientStop Color=`"$b`" Offset=`"1`"/></LinearGradientBrush></Ellipse.Fill></Ellipse><TextBlock Text=`"Modo $modo`" FontSize=`"17`" FontWeight=`"SemiBold`" Foreground=`"#2F4A45`" Margin=`"10,0,0,0`"/></StackPanel>"
}

function Lamina([string]$cuerpo, [int]$ancho, [string]$margen, [double]$escala, [string]$salida) {
  $x = @"
<Grid xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation" Width="$ancho" UseLayoutRounding="True" TextOptions.TextRenderingMode="Grayscale" TextOptions.TextHintingMode="Fixed" TextElement.FontFamily="$F">
  <Grid.Background><LinearGradientBrush StartPoint="0,0" EndPoint="0,1"><GradientStop Color="#E5E7E0" Offset="0"/><GradientStop Color="#ECE7DF" Offset="1"/></LinearGradientBrush></Grid.Background>
  <Rectangle><Rectangle.Fill><RadialGradientBrush Center="0,0" GradientOrigin="0,0" RadiusX="0.5" RadiusY="0.24"><GradientStop Color="#8C9EC2B3" Offset="0"/><GradientStop Color="#009EC2B3" Offset="1"/></RadialGradientBrush></Rectangle.Fill></Rectangle>
  <Rectangle><Rectangle.Fill><RadialGradientBrush Center="1,1" GradientOrigin="1,1" RadiusX="0.5" RadiusY="0.24"><GradientStop Color="#F2E8DDCF" Offset="0"/><GradientStop Color="#00E8DDCF" Offset="1"/></RadialGradientBrush></Rectangle.Fill></Rectangle>
  <StackPanel Margin="$margen">$cuerpo</StackPanel>
</Grid>
"@
  $v = [Windows.Markup.XamlReader]::Parse($x)
  $v.Measure((New-Object Windows.Size $ancho, ([double]::PositiveInfinity)))
  $alto = [Math]::Ceiling($v.DesiredSize.Height)
  $v.Arrange((New-Object Windows.Rect 0, 0, $ancho, $alto)); $v.UpdateLayout()
  $r = New-Object Windows.Media.Imaging.RenderTargetBitmap ([int]($ancho * $escala)), ([int]($alto * $escala)), (96 * $escala), (96 * $escala), ([Windows.Media.PixelFormats]::Pbgra32)
  $r.Render($v)
  $e = New-Object Windows.Media.Imaging.PngBitmapEncoder
  $e.Frames.Add([Windows.Media.Imaging.BitmapFrame]::Create($r))
  $s = [IO.File]::Create($salida); try { $e.Save($s) } finally { $s.Close() }
  "{0} · {1} x {2} px · {3:N1} MB" -f (Split-Path $salida -Leaf), $r.PixelWidth, $r.PixelHeight, ((Get-Item $salida).Length / 1MB)
}

function Cabecera([string]$ceja, [string]$t1, [string]$t2, [string]$entrada, [int]$cuerpoTitulo, [string]$derecha) {
@"
<Grid><Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="Auto"/></Grid.ColumnDefinitions>
  <StackPanel VerticalAlignment="Bottom">
    <TextBlock Text="$ceja" FontSize="15" FontWeight="SemiBold" Foreground="#2F5A55"/>
    <TextBlock FontFamily="$FT" FontSize="$cuerpoTitulo" Foreground="#1B302C" Margin="-3,8,0,10"><Run Text="$t1"/><Run Text=" $t2" FontWeight="Light" Foreground="#4D7A73"/></TextBlock>
    <TextBlock Text="$entrada" FontSize="19" LineHeight="27" Foreground="#3E5752" TextWrapping="Wrap" MaxWidth="680" HorizontalAlignment="Left"/>
  </StackPanel>
  <Grid Grid.Column="1" VerticalAlignment="Bottom">$derecha</Grid>
</Grid>
"@
}

function Pie([string]$izq, [string]$margen) {
  "<Grid Margin=`"$margen`"><TextBlock Text=`"$izq`" FontSize=`"14`" Foreground=`"#566C67`"/><TextBlock Text=`"18 de diciembre de 2026`" FontSize=`"14`" Foreground=`"#566C67`" HorizontalAlignment=`"Right`"/></Grid>"
}

# ---------- Lámina principal: Inicio, Diario y Plan ----------
$notas = @('Cifra del día, macros en anillos y consejo con acciones.', 'Resumen, agua y el día en una línea de tiempo.', 'Semana en cápsulas y platos con panel de cristal sobre la foto.')
$vistas = @(@('01-inicio', 'Inicio'), @('02-diario', 'Diario'), @('03-plan', 'Plan'))
$c = Cabecera 'Andoni Performance · así queda en la app' 'Holst' 'esmerilado' 'Capturas reales de la app con el nuevo diseño, en modo claro y noche. Versión local, todavía sin publicar.' 78 (Paleta)
foreach ($m in 'claro', 'noche') {
  $c += Rotulo $m $(if ($m -eq 'claro') { '0,48,0,20' } else { '0,44,0,20' })
  $c += '<StackPanel Orientation="Horizontal">'
  for ($i = 0; $i -lt 3; $i++) { $c += Telefono (Join-Path $Capturas "final-3x\$($vistas[$i][0])-$m-390.png") $vistas[$i][1] $(if ($m -eq 'claro') { $notas[$i] } else { '' }) $(if ($i -lt 2) { 43 } else { 0 }) }
  $c += '</StackPanel>'
}
$c += Pie 'Capturas a 390 × 844 · datos ficticios («Alex»)' '0,48,0,0'
Lamina $c 1500 '100,76,100,46' 2 (Join-Path $PSScriptRoot 'lamina-principal.png')

# ---------- Resto de la app, una lámina por modo ----------
$resto = @(@('04-recetas', 'Recetas'), @('05-rango', 'Rango'), @('08-progreso', 'Progreso'), @('09-peso', 'Peso'), @('10-cuerpo', 'Cuerpo'),
  @('11-perfil', 'Perfil'), @('07-compras', 'Compras'), @('06-historial', 'Historial'), @('13-registrar', 'Registrar'), @('12-apariencia', 'Apariencia'))
foreach ($m in 'claro', 'noche') {
  $c = Cabecera 'Andoni Performance · así queda en la app' 'El resto' 'de la app' 'Capturas reales con el nuevo diseño. Versión local, todavía sin publicar.' 64 (Rotulo $m '0,0,0,6')
  for ($f = 0; $f -lt 2; $f++) {
    $c += "<StackPanel Orientation=`"Horizontal`" Margin=`"0,$(if ($f) { 40 } else { 44 }),0,0`">"
    for ($i = 0; $i -lt 5; $i++) { $r = $resto[$f * 5 + $i]; $c += Telefono (Join-Path $Capturas "final\$($r[0])-$m-390.png") $r[1] '' $(if ($i -lt 4) { 36 } else { 0 }) }
    $c += '</StackPanel>'
  }
  $c += Pie 'Capturas a 390 × 844 · datos ficticios («Alex»)' '0,46,0,0'
  Lamina $c 2344 '89,70,89,44' 1 (Join-Path $PSScriptRoot "lamina-resto-$m.png")
}
