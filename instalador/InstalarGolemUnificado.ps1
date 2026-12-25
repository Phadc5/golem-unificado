
# Instalador do Golem Unificado - criado por Pedrao_PH
# Baixa a versao atual do GitHub oficial, confere tamanho e SHA-256,
# instala em %USERPROFILE%\GolemUnificado preservando a configuracao.
Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing
[System.Windows.Forms.Application]::EnableVisualStyles()
$destino = Join-Path $env:USERPROFILE 'GolemUnificado'
$manifestoUrl = 'https://raw.githubusercontent.com/Phadc5/golem-unificado/main/atualizacao.json'
$form = New-Object System.Windows.Forms.Form
$form.Text='Instalar o Golem Unificado'; $form.Size=New-Object System.Drawing.Size(560,440)
$form.StartPosition='CenterScreen'; $form.FormBorderStyle='FixedDialog'; $form.MaximizeBox=$false
$form.BackColor=[System.Drawing.Color]::FromArgb(18,10,26); $form.ForeColor=[System.Drawing.Color]::White
$titulo=New-Object System.Windows.Forms.Label; $titulo.Text='GOLEM UNIFICADO'
$titulo.Font=New-Object System.Drawing.Font('Segoe UI',24,[System.Drawing.FontStyle]::Bold)
$titulo.Location=New-Object System.Drawing.Point(28,26); $titulo.AutoSize=$true; $form.Controls.Add($titulo)
$sub=New-Object System.Windows.Forms.Label
$sub.Text="Studio + TTS + Bot num aplicativo so.`nBaixa a versao atual do GitHub e se atualiza sozinho depois."
$sub.Font=New-Object System.Drawing.Font('Segoe UI',10.5); $sub.ForeColor=[System.Drawing.Color]::FromArgb(212,212,216)
$sub.Location=New-Object System.Drawing.Point(30,78); $sub.AutoSize=$true; $form.Controls.Add($sub)
$etapa=New-Object System.Windows.Forms.Label; $etapa.Text='Pronto para instalar em '+$destino
$etapa.Font=New-Object System.Drawing.Font('Segoe UI',11,[System.Drawing.FontStyle]::Bold)
$etapa.Location=New-Object System.Drawing.Point(28,140); $etapa.Size=New-Object System.Drawing.Size(500,26); $form.Controls.Add($etapa)
$barra=New-Object System.Windows.Forms.ProgressBar; $barra.Location=New-Object System.Drawing.Point(28,176)
$barra.Size=New-Object System.Drawing.Size(500,26); $barra.Minimum=0; $barra.Maximum=100; $barra.Style='Continuous'; $form.Controls.Add($barra)
$pct=New-Object System.Windows.Forms.Label; $pct.Text='0%'
$pct.Font=New-Object System.Drawing.Font('Segoe UI',20,[System.Drawing.FontStyle]::Bold)
$pct.ForeColor=[System.Drawing.Color]::FromArgb(167,139,250); $pct.Location=New-Object System.Drawing.Point(28,212); $pct.AutoSize=$true; $form.Controls.Add($pct)
$credito=New-Object System.Windows.Forms.Label; $credito.Text='criado por Pedrao_PH'
$credito.Font=New-Object System.Drawing.Font('Segoe UI',9); $credito.ForeColor=[System.Drawing.Color]::FromArgb(113,113,122)
$credito.Location=New-Object System.Drawing.Point(28,368); $credito.AutoSize=$true; $form.Controls.Add($credito)
$botao=New-Object System.Windows.Forms.Button; $botao.Text='Instalar agora'
$botao.Font=New-Object System.Drawing.Font('Segoe UI',12,[System.Drawing.FontStyle]::Bold)
$botao.BackColor=[System.Drawing.Color]::FromArgb(124,58,237); $botao.ForeColor=[System.Drawing.Color]::White; $botao.FlatStyle='Flat'
$botao.Location=New-Object System.Drawing.Point(330,352); $botao.Size=New-Object System.Drawing.Size(198,42); $form.Controls.Add($botao)
function Avancar([int]$para,[string]$texto){ $etapa.Text=$texto; while($barra.Value -lt $para){ $barra.Value=[Math]::Min($para,$barra.Value+2); $pct.Text="$($barra.Value)%"; [System.Windows.Forms.Application]::DoEvents(); Start-Sleep -Milliseconds 20 }; $pct.Text="$para%"; [System.Windows.Forms.Application]::DoEvents() }
function Fechar-MotorAntigo {
  try { Get-Process GolemUnificado -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue } catch {}
  try {
    $donos=@(4320,4321,4324,4325,4326,4327,4328,4329 | ForEach-Object { Get-NetTCPConnection -LocalPort $_ -State Listen -ErrorAction SilentlyContinue } | Select-Object -ExpandProperty OwningProcess -Unique)
    foreach($id in $donos){ $p=Get-CimInstance Win32_Process -Filter "ProcessId=$id" -ErrorAction SilentlyContinue
      if($p -and $p.Name -eq 'node.exe' -and [string]$p.CommandLine -like '*GolemUnificado*server.js*'){ Stop-Process -Id $id -Force -ErrorAction SilentlyContinue } }
  } catch {}
}
$botao.Add_Click({
  if($botao.Text -eq 'Abrir o Golem Unificado'){ $exe=Join-Path $destino 'GolemUnificado.exe'; if(Test-Path $exe){ Start-Process $exe -WorkingDirectory $destino }; $form.Close(); return }
  $botao.Enabled=$false
  $tmp = Join-Path $env:TEMP ('golem-unificado-' + [guid]::NewGuid().ToString('N'))
  try {
    Avancar 8 'Verificando o Node.js...'
    if(-not (Get-Command node -ErrorAction SilentlyContinue) -and -not (Test-Path 'C:\Program Files\nodejs\node.exe')){
      Avancar 16 'Instalando o Node.js gratis pelo winget...'
      Start-Process 'winget' -ArgumentList 'install','--id','OpenJS.NodeJS.LTS','-e','--accept-source-agreements','--accept-package-agreements' -Wait -WindowStyle Hidden
      if(-not (Test-Path 'C:\Program Files\nodejs\node.exe')){ throw 'Node.js nao instalou. Instale o Node.js LTS gratis e rode de novo.' }
    }
    New-Item -ItemType Directory -Force -Path $tmp | Out-Null
    Avancar 24 'Buscando a versao atual no GitHub...'
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    $man = Invoke-RestMethod -Uri $manifestoUrl -UseBasicParsing
    $partes = @($man.parts); if($partes.Count -eq 0){ $partes = @($man.url) }
    $b64 = ''
    for($i=0; $i -lt $partes.Count; $i++){
      Avancar (24 + [int](36 * ($i+1) / $partes.Count)) ("Baixando o pacote, parte {0} de {1} (versao {2})..." -f ($i+1), $partes.Count, $man.version)
      $b64 += (Invoke-WebRequest -Uri $partes[$i] -UseBasicParsing).Content
    }
    $zip = Join-Path $tmp 'pacote.zip'
    [IO.File]::WriteAllBytes($zip, [Convert]::FromBase64String(($b64 -replace '\s','')))
    $info = Get-Item $zip
    if($man.size -and $info.Length -ne [int64]$man.size){ throw 'O pacote baixado veio com tamanho diferente. Tente de novo.' }
    $hash = (Get-FileHash $zip -Algorithm SHA256).Hash.ToLower()
    if($man.sha256 -and $hash -ne ([string]$man.sha256).ToLower()){ throw 'O pacote baixado nao conferiu (SHA-256). Tente de novo.' }
    Avancar 68 'Instalando (sua configuracao fica preservada)...'
    $extraido = Join-Path $tmp 'extraido'
    Expand-Archive -LiteralPath $zip -DestinationPath $extraido -Force
    Fechar-MotorAntigo; Start-Sleep -Milliseconds 600
    New-Item -ItemType Directory -Force -Path $destino | Out-Null
    Get-ChildItem $extraido | ForEach-Object { Copy-Item $_.FullName $destino -Recurse -Force }
    Avancar 82 'Instalando a biblioteca do TikTok...'
    $pastaTts = Join-Path $destino 'modulos\tts'
    if((Test-Path $pastaTts) -and -not (Test-Path (Join-Path $pastaTts 'node_modules\tiktok-live-connector'))){
      $npm='C:\Program Files\nodejs\npm.cmd'; $c=Get-Command npm -ErrorAction SilentlyContinue; if($c){ $npm=$c.Source }
      if(Test-Path $npm){ Push-Location $pastaTts; try{ & $npm install --no-fund --no-audit tiktok-live-connector@^2.0.0 2>$null | Out-Null }catch{}; Pop-Location }
    }
    Avancar 92 'Criando o atalho na Area de Trabalho...'
    $shell=New-Object -ComObject WScript.Shell
    $a=$shell.CreateShortcut((Join-Path ([Environment]::GetFolderPath('Desktop')) 'Golem Unificado.lnk'))
    $a.TargetPath=Join-Path $destino 'GolemUnificado.exe'; $a.WorkingDirectory=$destino
    $a.IconLocation=(Join-Path $destino 'golem.ico')+',0'; $a.Description='Golem Unificado - Studio + TTS + Bot'; $a.Save()
    Avancar 100 ("Concluido! Golem Unificado {0} instalado." -f $man.version)
    $botao.Text='Abrir o Golem Unificado'; $botao.Enabled=$true
  } catch {
    $etapa.Text='Algo deu errado: '+$_.Exception.Message; $botao.Text='Tentar de novo'; $botao.Enabled=$true
  } finally {
    Remove-Item $tmp -Recurse -Force -ErrorAction SilentlyContinue
  }
})
[void]$form.ShowDialog()
