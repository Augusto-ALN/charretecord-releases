# Charretecord: instalacao pelo PowerShell.
#
# Baixa o instalador da ultima versao publicada no GitHub e so o executa se o SHA-512 bater com o do
# latest.yml da mesma versao. O instalador nao tem assinatura de codigo paga; por isso, baixado pelo
# navegador, o Windows mostra o aviso do SmartScreen. As versoes sao assinadas pelo Charretecord
# (Ed25519): veja "Atualizacoes assinadas" no README.
#
# Uso (PowerShell):
#   irm https://github.com/Augusto-ALN/charretecord-releases/raw/master/instalar.ps1 | iex
#
# Texto so em ASCII: o PowerShell 5 le scripts baixados sem saber a codificacao.

& {
    $ErrorActionPreference = 'Stop'
    $ProgressPreference = 'SilentlyContinue'
    [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12

    $base = 'https://github.com/Augusto-ALN/charretecord-releases/releases/latest/download'
    Write-Host '==> Procurando a ultima versao do Charretecord' -ForegroundColor Cyan
    $yml = (Invoke-WebRequest "$base/latest.yml" -UseBasicParsing).Content
    if ($yml -is [byte[]]) { $yml = [Text.Encoding]::UTF8.GetString($yml) }
    $version = [regex]::Match($yml, '(?m)^version:\s*(\S+)').Groups[1].Value
    $file = [regex]::Match($yml, '(?m)^path:\s*(\S+)').Groups[1].Value
    $sha = [regex]::Match($yml, '(?m)^sha512:\s*(\S+)').Groups[1].Value
    if (-not $version -or $file -notmatch '^Charretecord-Setup-[\w\.-]+\.exe$' -or -not $sha) { throw 'Nao foi possivel ler a versao publicada.' }

    $dir = Join-Path $env:TEMP "charretecord-instalar-$version"
    New-Item -ItemType Directory -Force $dir | Out-Null
    $exe = Join-Path $dir $file
    Write-Host "==> Baixando o Charretecord $version (cerca de 120 MB)" -ForegroundColor Cyan
    Invoke-WebRequest "$base/$file" -OutFile $exe -UseBasicParsing

    $sha512 = [Security.Cryptography.SHA512]::Create()
    $stream = [IO.File]::OpenRead($exe)
    try { $got = [Convert]::ToBase64String($sha512.ComputeHash($stream)) } finally { $stream.Dispose() }
    if ($got -ne $sha) {
        Remove-Item $exe -Force
        throw 'O arquivo baixado nao confere com o publicado (SHA-512 diferente). Nada foi instalado.'
    }

    if ($env:CHARRETECORD_SO_BAIXAR) { Write-Host "Conferido: $exe"; return }

    Write-Host '==> Instalando (o Charretecord abre sozinho no fim)' -ForegroundColor Cyan
    Start-Process $exe -Wait
    Remove-Item $dir -Recurse -Force -ErrorAction SilentlyContinue
    Write-Host 'Pronto!' -ForegroundColor Green
}
