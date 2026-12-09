param(
    [bool]$bitlocker = $true, [bool]$polices = $true, [bool]$ext_readapt = $false,
    [bool]$ext_natural = $false, [bool]$raccourci_mediation = $true,
    [bool]$compte_admin = $false, [bool]$balabolka = $false,
    [bool]$langue_fr = $true, [bool]$alim_optim = $true, [bool]$update_notice = $true
)
$Options = @{
    bitlocker = $bitlocker; polices = $polices; ext_readapt = $ext_readapt
    ext_natural = $ext_natural; raccourci_mediation = $raccourci_mediation
    compte_admin = $compte_admin; balabolka = $balabolka
    langue_fr = $langue_fr; alim_optim = $alim_optim; update_notice = $update_notice
}
# ============================================================
# INSTALL PC - Version 2.0.2 (script + lanceur .bat, sans exe)
# Les options ci-dessous sont remplacees par le HTML generateur.
# Valeurs par defaut = ce qui est coche sur la page.
# ============================================================
$Options = @{
    bitlocker          = $true
    polices            = $true
    ext_readapt        = $false
    ext_natural        = $false
    raccourci_mediation= $true
    compte_admin       = $false
    balabolka          = $false
    langue_fr          = $true
    alim_optim         = $true
    update_notice      = $true
}

$IsAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $IsAdmin) {
    if ($PSCommandPath) {
        Start-Process powershell.exe -ArgumentList "-NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`"" -Verb RunAs
    } else {
        Start-Process ([System.Diagnostics.Process]::GetCurrentProcess().MainModule.FileName) -Verb RunAs
    }
    exit
}

Add-Type -AssemblyName PresentationFramework
Add-Type -AssemblyName System.Windows.Forms

# --- Anti-double-lancement ---
$mutex = New-Object System.Threading.Mutex($false, "Global\InstallPC_Mutex")
if (-not $mutex.WaitOne(0)) {
    [System.Windows.Forms.MessageBox]::Show("Une installation est deja en cours. Attends sa fin.", "Install_PC") | Out-Null
    exit
}

# --- Log ---
$Source = Split-Path -Parent ([System.Diagnostics.Process]::GetCurrentProcess().MainModule.FileName)
$LogFile = Join-Path $Source "install_PC_log.txt"
function Log-File { param([string]$msg)
    try { [System.IO.File]::AppendAllText($LogFile, ("[{0}] {1}" -f (Get-Date -Format "HH:mm:ss"), $msg) + [Environment]::NewLine) } catch {}
}

# --- Compte cible ---
$targetUser = $null
$active = (Get-CimInstance Win32_ComputerSystem -ErrorAction SilentlyContinue).UserName
if ($active) { $n = ($active -split '\\')[-1]; if ($n -like "ordi*") { $targetUser = $n } }
if (-not $targetUser) {
    $c = Get-ChildItem "C:\Users" -Directory -Filter "ordi*" -ErrorAction SilentlyContinue | Sort-Object LastWriteTime -Descending | Select-Object -First 1
    if ($c) { $targetUser = $c.Name }
}

# --- URLs ---
$UrlPolices   = "https://github.com/user-attachments/files/35419368/Polices.zip"
$UrlBalabolka = "https://www.cross-plus-a.com/balabolka_portable.zip"
$UrlNVSA      = "https://api.github.com/repos/gexgd0419/NaturalVoiceSAPIAdapter/releases/latest"

$PublicDesktop = [Environment]::GetFolderPath("CommonDesktopDirectory")
$UserDesktop   = [Environment]::GetFolderPath("Desktop")
$Desktop = $PublicDesktop
$tf = Join-Path $PublicDesktop (".wt_" + (Get-Random))
try { "t" | Out-File $tf -Force -ErrorAction Stop; Remove-Item $tf -Force } catch { $Desktop = $UserDesktop }

function Test-Internet {
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    foreach ($probe in @("https://github.com","https://www.google.com","https://www.microsoft.com")) {
        try { $null = Invoke-WebRequest -Uri $probe -UseBasicParsing -TimeoutSec 8 -ErrorAction Stop; return $true } catch {}
    }
    return $false
}

# ============================================================
# ETAPES LOURDES (executees dans un RUNSPACE -> pas de gel UI)
# ============================================================
function Install-NVSA {
    $nvsaDst = "C:\Tools\NVSA"; $verFile = Join-Path $nvsaDst "version.txt"
    $release = Invoke-RestMethod -Uri $UrlNVSA -Headers @{ "User-Agent" = "InstallPC" } -UseBasicParsing
    $asset = $release.assets | Where-Object { $_.name -like "*x86_x64.zip" } | Select-Object -First 1
    if (-not $asset) { throw "Asset NVSA introuvable" }
    $installedVer = if (Test-Path $verFile) { (Get-Content $verFile -Raw).Trim() } else { $null }
    if ($installedVer -eq $asset.name -and (Test-Path (Join-Path $nvsaDst "Installer.exe"))) {
        $inst = Get-ChildItem $nvsaDst -Filter "Installer.exe" -Recurse | Select-Object -First 1
        Unblock-File $inst.FullName -EA SilentlyContinue
        Start-Process $inst.FullName -ArgumentList "/S" -WorkingDirectory $inst.DirectoryName -Wait
        return "NVSA a jour"
    }
    $zip = Join-Path $env:TEMP $asset.name
    Invoke-WebRequest -Uri $asset.browser_download_url -OutFile $zip -UseBasicParsing -TimeoutSec 120
    Unblock-File $zip -EA SilentlyContinue
    if (Test-Path $nvsaDst) { Remove-Item $nvsaDst -Recurse -Force -EA SilentlyContinue }
    New-Item -ItemType Directory -Path $nvsaDst -Force | Out-Null
    Expand-Archive $zip -DestinationPath $nvsaDst -Force
    $inst = Get-ChildItem $nvsaDst -Filter "Installer.exe" -Recurse | Select-Object -First 1
    if (-not $inst) { throw "Installer.exe NVSA introuvable" }
    Unblock-File $inst.FullName -EA SilentlyContinue
    Start-Process $inst.FullName -ArgumentList "/S" -WorkingDirectory $inst.DirectoryName -Wait
    $asset.name | Out-File $verFile -Encoding ASCII -Force
    return "NVSA installe"
}

function Install-Balabolka {
    $dst = "C:\Tools\balabolka_portable"
    $exe = Get-ChildItem $dst -Filter "balabolka.exe" -Recurse -EA SilentlyContinue | Select-Object -First 1
    if (-not $exe) {
        $zip = Join-Path $env:TEMP "balabolka.zip"
        [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
        Invoke-WebRequest -Uri $UrlBalabolka -OutFile $zip -UseBasicParsing -TimeoutSec 90
        Unblock-File $zip -EA SilentlyContinue
        if (Test-Path $dst) { Remove-Item $dst -Recurse -Force -EA SilentlyContinue }
        New-Item -ItemType Directory -Path $dst -Force | Out-Null
        Expand-Archive $zip -DestinationPath $dst -Force
        Remove-Item $zip -Force -EA SilentlyContinue
        $exe = Get-ChildItem $dst -Filter "balabolka.exe" -Recurse -EA SilentlyContinue | Select-Object -First 1
    }
    if (-not $exe) { throw "balabolka.exe introuvable" }
    Unblock-File $exe.FullName -EA SilentlyContinue
    return $exe.FullName
}

function Install-Polices {
    $regName = "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Fonts"
    $marker  = "C:\Tools\polices_installees.flag"
    if (Test-Path $marker) { return "SKIP" }
    $fonts = (Get-ItemProperty -Path $regName -EA SilentlyContinue).PSObject.Properties.Name
    if ($fonts | Where-Object { $_ -match "OpenDyslexic|Luciole|Andika|Accessible DfA" }) {
        (Get-Date) | Out-File $marker -Encoding ASCII -Force
        return "SKIP"
    }
    $zip = Join-Path $env:TEMP "polices.zip"; $ext = Join-Path $env:TEMP "polices_ext"
    [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
    Invoke-WebRequest -Uri $UrlPolices -OutFile $zip -UseBasicParsing -TimeoutSec 90
    Unblock-File $zip -EA SilentlyContinue
    $b = [System.IO.File]::ReadAllBytes($zip)
    if ($b.Length -lt 4 -or $b[0] -ne 0x50 -or $b[1] -ne 0x4B) { throw "Polices.zip invalide" }
    if (Test-Path $ext) { Remove-Item $ext -Recurse -Force -EA SilentlyContinue }
    New-Item -ItemType Directory -Path $ext -Force | Out-Null
    Expand-Archive $zip -DestinationPath $ext -Force
    $fontDir = [Environment]::GetFolderPath("Fonts")
    $files = Get-ChildItem $ext -Recurse -File | Where-Object { $_.Extension -in ".ttf",".otf",".ttc" }
    $nb = 0
    foreach ($f in $files) {
        Copy-Item $f.FullName -Destination $fontDir -Force
        $val = $f.BaseName + " (TrueType)"
        if ($f.Extension -eq ".otf") { $val = $f.BaseName + " (OpenType)" }
        New-ItemProperty -Path $regName -Name $val -Value (Join-Path $fontDir $f.Name) -PropertyType String -Force | Out-Null
        $nb++
    }
    if (-not (Test-Path (Split-Path $marker))) { New-Item -ItemType Directory -Path (Split-Path $marker) -Force | Out-Null }
    (Get-Date) | Out-File $marker -Encoding ASCII -Force
    Remove-Item $zip -Force -EA SilentlyContinue
    Remove-Item $ext -Recurse -Force -EA SilentlyContinue
    return "$nb polices"
}

# ============================================================
# ETAPES LEGERES (executees dans le thread UI -> MessageBox OK)
# ============================================================
function Invoke-CleBitlocker {
    if (($env:COMPUTERNAME -notlike "PNL*") -and ($env:USERNAME -notlike "ordi*")) {
        [void][System.Windows.MessageBox]::Show("Outil reserve aux PC lyceens de Normandie.","Acces refuse","OK","Warning"); return $false
    }
    $SelfPath = [System.Diagnostics.Process]::GetCurrentProcess().MainModule.FileName
    if ($SelfPath.Substring(0,1) -ne "C") {
        [void][System.Windows.MessageBox]::Show("Lance l'outil depuis le disque C:.","Info","OK","Warning"); return $false
    }
    try {
        $cn = $env:COMPUTERNAME; $un = $env:USERNAME; $d = Get-Date -Format "yyyy-MM-dd_HH-mm-ss"
        $fp = Join-Path $Desktop ("Cle-BitLocker_${cn}_${un}_${d}.txt")
        $BLV = Get-BitLockerVolume -MountPoint "C:"
        $Recovery = ($BLV.KeyProtector | Where-Object { $_.KeyProtectorType -eq "RecoveryPassword" }).RecoveryPassword
        $others = (Get-LocalUser | Where-Object { $_.Name -ne $un -and $_.Name -ne "Admin" } | Select-Object -ExpandProperty Name) -join ", "
        if (-not $others) { $others = "Aucun autre compte local" }
        @(
            "==== INFORMATIONS DE CET ORDINATEUR ===="
            "Nom du PC   : $cn"
            "Utilisateur : $un"
            "Date        : $(Get-Date)"
            ""
            "==== CLE BITLOCKER DU DISQUE DUR (C:) ===="
            $Recovery
            ""
            "==== COMPTES DE CONNEXION ===="
            "Compte Region : $un@educ.normandie.fr (existe tant que tu es lyceen)"
            "Compte personnel : .\Admin"
            
        ) | Out-File -FilePath $fp -Encoding UTF8 -Force
        if ($Options.compte_admin) {
            $jour = (Get-Date).DayOfWeek
            $pp = switch ($jour) {
                "Monday"    { [Text.Encoding]::UTF8.GetString([Convert]::FromBase64String("bGF2YW5kZQ==")) }
                "Tuesday"   { [Text.Encoding]::UTF8.GetString([Convert]::FromBase64String("bWF1dmU=")) }
                "Wednesday" { [Text.Encoding]::UTF8.GetString([Convert]::FromBase64String("bWVudGhl")) }
                "Thursday"  { [Text.Encoding]::UTF8.GetString([Convert]::FromBase64String("amF1bmU=")) }
                "Friday"    { [Text.Encoding]::UTF8.GetString([Convert]::FromBase64String("dmVydA==")) }
                "Saturday"  { [Text.Encoding]::UTF8.GetString([Convert]::FromBase64String("c2FmcmFu")) }
                "Sunday"    { [Text.Encoding]::UTF8.GetString([Convert]::FromBase64String("ZGVuaW0=")) }
            }
            $sec = ConvertTo-SecureString $pp -AsPlainText -Force
            if (-not (Get-LocalUser -Name "Admin" -EA SilentlyContinue)) {
                New-LocalUser -Name "Admin" -Password $sec | Out-Null
                net user Admin /logonpasswordchg:yes | Out-Null
            }
            $ag = (Get-LocalGroup | Where-Object { $_.SID -eq "S-1-5-32-544" }).Name
            Add-LocalGroupMember -Group $ag -Member "Admin" -EA SilentlyContinue | Out-Null
        }
        $msg = @("Cle BitLocker obtenue !","La cle est :","$Recovery","Enregistree dans un fichier sur le bureau.","Il FAUT en garder une copie ailleurs !","Prends une photo de cet ecran !") -join [Environment]::NewLine
        [void][System.Windows.MessageBox]::Show($msg,"Confirmation","OK","Information")
        return $true
    } catch {
        [void][System.Windows.MessageBox]::Show($_.Exception.Message,"Erreur","OK","Error"); return $false
    }
}

function Set-LangueFR {
    try {
        $cur = Get-WinUserLanguageList
        if (($cur[0].LanguageTag -notmatch "^fr") -or ($cur[0].InputMethodTips -notcontains "040C:0000040C")) {
            $l = New-WinUserLanguageList "fr-FR"
            $l[0].InputMethodTips.Clear(); $l[0].InputMethodTips.Add("040C:0000040C")
            Set-WinUserLanguageList $l -Force
            return "Langue/clavier remis en francais"
        }
        return "Deja en francais"
    } catch { return "ECHEC" }
}

function Set-Alimentation {
    try {
        powercfg /setacvalueindex SCHEME_CURRENT SUB_BUTTONS LIDACTION 1   | Out-Null
        powercfg /setdcvalueindex SCHEME_CURRENT SUB_BUTTONS LIDACTION 1   | Out-Null
        powercfg /setacvalueindex SCHEME_CURRENT SUB_BUTTONS PBUTTONACTION 1 | Out-Null
        powercfg /setdcvalueindex SCHEME_CURRENT SUB_BUTTONS PBUTTONACTION 1 | Out-Null
        powercfg /setacvalueindex SCHEME_CURRENT SUB_SLEEP STANDBYIDLE 0  | Out-Null
        powercfg /setactive SCHEME_CURRENT | Out-Null
        return "Capot/bouton = arreter ; veille secteur = desactivee"
    } catch { return "ECHEC" }
}

function Set-UpdateNotice {
    try {
        $p = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU"
        if (-not (Test-Path $p)) { New-Item -Path $p -Force | Out-Null }
        Set-ItemProperty -Path $p -Name "NoAutoRebootWithLoggedOnUsers" -Value 1 -Type DWord
        return "Prevention avant redemarrage mise a jour"
    } catch { return "ECHEC" }
}

function Set-Favoris {
    param([string[]]$urls)
    try {
        $fb = $urls | ForEach-Object { @{ name = "Mediation numerique"; url = $_; show_on_bookmark_bar = "Always" } } | ConvertTo-Json -Compress
        foreach ($pol in @("HKLM:\SOFTWARE\Policies\Microsoft\Edge","HKLM:\SOFTWARE\Policies\Google\Chrome")) {
            if (-not (Test-Path $pol)) { New-Item -Path $pol -Force | Out-Null }
            Set-ItemProperty -Path $pol -Name "FavoriteBar" -Value $fb -Type String
        }
        return "Favoris Edge/Chrome"
    } catch { return "ECHEC" }
}

function Set-Extensions {
    param([bool]$readapt, [bool]$natural)
    try {
        $map = @{}
        if ($readapt) { $map["emgfmfgandmhbgleikkoaebngboghfpe"] = @{ installation_mode="normal_installed"; update_url="https://clients2.google.com/service/update2/crx" } }
        if ($natural) { $map["kohfgcgbkjodfcfkcackpagifgbcmimk"] = @{ installation_mode="normal_installed"; update_url="https://clients2.google.com/service/update2/crx" } }
        if ($map.Count -eq 0) { return "Aucune extension" }
        $json = $map | ConvertTo-Json -Compress -Depth 5
        foreach ($pol in @("HKLM:\SOFTWARE\Policies\Microsoft\Edge","HKLM:\SOFTWARE\Policies\Google\Chrome")) {
            if (-not (Test-Path $pol)) { New-Item -Path $pol -Force | Out-Null }
            Set-ItemProperty -Path $pol -Name "ExtensionSettings" -Value $json -Type String
        }
        return "Extensions poussees"
    } catch { return "ECHEC" }
}
function New-RaccourciBureau {
    param([string]$url, [string]$nom, [string]$dest)
    try {
        $u = [Uri]$url
        $base = "$($u.Scheme)://$($u.Host)"
        $ico = Join-Path $env:ProgramData ("$nom.ico")
        $tmp = Join-Path $env:TEMP ("$nom.src")
        $ok = $false
        foreach ($cand in @("$base/favicon.ico","$base/apple-touch-icon.png","$base/favicon.png")) {
            try { Invoke-WebRequest -Uri $cand -OutFile $tmp -UseBasicParsing -TimeoutSec 10 -EA Stop; $ok = $true; break } catch {}
        }
        $iconPath = $null
        if ($ok) {
            try {
                Add-Type -AssemblyName System.Drawing
                $img = [System.Drawing.Image]::FromFile($tmp)
                $bmp = New-Object System.Drawing.Bitmap($img, 48, 48)
                $hicon = $bmp.GetHicon()
                $icon = [System.Drawing.Icon]::FromHandle($hicon)
                $fs = [System.IO.File]::Create($ico)
                $icon.Save($fs); $fs.Close()
                $icon.Dispose(); $bmp.Dispose(); $img.Dispose()
                if (Test-Path $ico) { $iconPath = $ico }
            } catch {}
            Remove-Item $tmp -Force -EA SilentlyContinue
        }
        $sh = New-Object -ComObject WScript.Shell
        $ln = $sh.CreateShortcut($dest)
        $ln.TargetPath = $url
        $ln.WorkingDirectory = "C:\Windows"
        $ln.Description = $nom
        $ln.IconLocation = if ($iconPath) { $iconPath } else { "shell32.dll,13" }
        $ln.Save()
        [Runtime.InteropServices.Marshal]::ReleaseComObject($sh) | Out-Null
        return "Raccourci + favicon"
    } catch { return "ECHEC raccourci" }
}
# ============================================================
# INTERFACE
# ============================================================
[xml]$xaml = @"
<Window xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
        xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
        Title="Installation des logiciels" Height="520" Width="520"
        WindowStartupLocation="CenterScreen" ResizeMode="NoResize"
        Background="#FFFFFF" FontFamily="Segoe UI">
    <Grid>
        <Grid.RowDefinitions>
            <RowDefinition Height="Auto"/><RowDefinition Height="Auto"/>
            <RowDefinition Height="*"/><RowDefinition Height="Auto"/>
        </Grid.RowDefinitions>
        <Border Grid.Row="0" Padding="24,16,24,16">
            <Border.Background>
                <LinearGradientBrush StartPoint="0,0" EndPoint="1,0">
                    <GradientStop Color="#003C7D" Offset="0"/><GradientStop Color="#0066B3" Offset="1"/>
                </LinearGradientBrush>
            </Border.Background>
            <StackPanel>
                <TextBlock Text="Installation des logiciels" FontSize="20" FontWeight="Bold" Foreground="White"/>
                <TextBlock Text="Tout se fait automatiquement. Connexion internet requise." FontSize="12" Foreground="#D6E4F0" Margin="0,3,0,0"/>
            </StackPanel>
        </Border>
        <Border x:Name="BannerWarn" Grid.Row="1" Background="#FFF3E0" Padding="16,10,16,10" Visibility="Collapsed">
            <TextBlock Text="Pas de connexion internet. Certaines installations ne pourront pas se faire." FontSize="12" Foreground="#B26A00" TextWrapping="Wrap"/>
        </Border>
        <ScrollViewer Grid.Row="2" VerticalScrollBarVisibility="Auto" Padding="24,10,24,6">
            <StackPanel x:Name="PanelStatus"/>
        </ScrollViewer>
        <StackPanel Grid.Row="3" Margin="24,6,24,18">
            <ProgressBar x:Name="Progress" Height="10" Minimum="0" Maximum="100" Value="0" Foreground="#00A651" Background="#E6E6E6" BorderThickness="0"/>
            <TextBlock x:Name="StatusText" Text="Preparation..." FontSize="12" Foreground="#444444" Margin="0,6,0,0"/>
            <Button x:Name="BtnDone" Content="Terminer" Height="44" FontSize="15" FontWeight="Bold" Foreground="White" BorderThickness="0" Cursor="Hand" Margin="0,10,0,0" Visibility="Collapsed">
                <Button.Template><ControlTemplate TargetType="Button"><Border Background="#003C7D" CornerRadius="10"><ContentPresenter HorizontalAlignment="Center" VerticalAlignment="Center"/></Border></ControlTemplate></Button.Template>
            </Button>
        </StackPanel>
    </Grid>
</Window>
"@
$reader = New-Object System.Xml.XmlNodeReader $xaml
$Window = [Windows.Markup.XamlReader]::Load($reader)
$PanelStatus = $Window.FindName("PanelStatus"); $Progress = $Window.FindName("Progress")
$StatusText = $Window.FindName("StatusText"); $BtnDone = $Window.FindName("BtnDone")
$BannerWarn = $Window.FindName("BannerWarn")

# Fonctions UI thread-safe (utilisables depuis le runspace)
function UI-Add  { param([string]$t) $Window.Dispatcher.Invoke([Action]{
    $tb = New-Object System.Windows.Controls.TextBlock; $tb.Text="  En cours : $t"; $tb.FontSize=13
    $tb.Margin=New-Object System.Windows.Thickness(0,3,0,3); $tb.Tag=$t
    $PanelStatus.Children.Add($tb)|Out-Null; $StatusText.Text="En cours : $t" }) }
function UI-Done { param([string]$t) $Window.Dispatcher.Invoke([Action]{
    foreach($c in $PanelStatus.Children){ if($c.Tag -eq $t){$c.Text="  OK  $t";$c.Foreground=[System.Windows.Media.Brushes]::Green} } }) }
function UI-Fail { param([string]$t) $Window.Dispatcher.Invoke([Action]{
    foreach($c in $PanelStatus.Children){ if($c.Tag -eq $t){$c.Text="  !!  $t";$c.Foreground=[System.Windows.Media.Brushes]::Orange} } }) }
function UI-Skip { param([string]$t) $Window.Dispatcher.Invoke([Action]{
    foreach($c in $PanelStatus.Children){ if($c.Tag -eq $t){$c.Text="  --  $t";$c.Foreground=[System.Windows.Media.Brushes]::Gray} } }) }
function UI-Prog { param([double]$p) $Window.Dispatcher.Invoke([Action]{ $Progress.Value=[math]::Min(100,$p) }) }

# ============================================================
# EXECUTION
# ============================================================
$Window.Add_ContentRendered({
    $online = Test-Internet
    if (-not $online) { $BannerWarn.Visibility = "Visible" }
    Log-File "=== Debut. En ligne=$online. Cible=$targetUser. PC=$env:COMPUTERNAME ==="

    # --- Etapes UI (MessageBox / registre) ---
    if ($Options.bitlocker) {
        UI-Add "Cle BitLocker"; Log-File "DEBUT BitLocker"
        try { if (Invoke-CleBitlocker) { UI-Done "Cle BitLocker"; Log-File "OK BitLocker" } else { UI-Fail "Cle BitLocker"; Log-File "ECHEC BitLocker" } }
        catch { UI-Fail "Cle BitLocker"; Log-File "ECHEC BitLocker $($_.Exception.Message)" }
        UI-Prog 15
    }
    if ($Options.compte_admin) { UI-Done "Compte Admin"; Log-File "OK Compte Admin (couple a BitLocker)" }

    UI-Add "Raccourcis + reglages"; Log-File "DEBUT reglages"
    try {
       if ($Options.raccourci_mediation) {
            $lnk = Join-Path $Desktop "Mediation numerique.lnk"
            $r = New-RaccourciBureau -url "https://mediation-numerique.normandie.fr" -nom "Mediation numerique" -dest $lnk
            Log-File "Raccourci Bureau: $r"
        }
        $ext = Set-Extensions -readapt $Options.ext_readapt -natural $Options.ext_natural; Log-File "Extensions: $ext"
        if ($Options.langue_fr)    { $r = Set-LangueFR;    Log-File "Langue: $r" }
        if ($Options.alim_optim)   { $r = Set-Alimentation; Log-File "Alim: $r" }
        if ($Options.update_notice){ $r = Set-UpdateNotice; Log-File "Update: $r" }
        UI-Done "Raccourcis + reglages"; Log-File "OK reglages"
    } catch { UI-Fail "Raccourcis + reglages"; Log-File "ECHEC reglages $($_.Exception.Message)" }
    UI-Prog 30

    # --- Etapes lourdes dans un RUNSPACE (anti-gel) ---
    $jobs = @()
    if ($Options.polices)   { $jobs += @{ name="Polices";   fn={ Install-Polices } } }
    if ($Options.balabolka) { $jobs += @{ name="Balabolka"; fn={ Install-Balabolka } } }
    if ($Options.balabolka) { $jobs += @{ name="NVSA";      fn={ Install-NVSA } } }

    if ($online -and $jobs.Count -gt 0) {
        $ps = [PowerShell]::Create()
        foreach ($j in $jobs) {
            UI-Add $j.name; Log-File "DEBUT $($j.name)"
            $ps.Commands.Clear()
            $ps.AddScript($j.fn.ToString()) | Out-Null
            $handle = $ps.BeginInvoke()
            while (-not $handle.IsCompleted) { Start-Sleep -Milliseconds 200 }
            $res = $ps.EndInvoke($handle)
            if ($ps.Streams.Error.Count -gt 0) {
                UI-Fail $j.name; Log-File "ECHEC $($j.name) : $($ps.Streams.Error[0])"
            } else {
                UI-Done $j.name; Log-File "OK $($j.name) : $($res -join ' ')"
            }
        }
        $ps.Dispose()
    } elseif (-not $online) {
        foreach ($j in $jobs) { UI-Fail "$($j.name) (hors-ligne)"; Log-File "ECHEC $($j.name) hors-ligne" }
    }
    UI-Prog 90

    # --- Raccourci Mes fichiers (UI) ---
    if ($Options.compte_admin -and $targetUser) {
        UI-Add "Raccourci Mes fichiers"; Log-File "DEBUT raccourci"
        try {
            $uf = "C:\Users\$targetUser"
            if ($uf -notmatch "\\Admin$") {
                if (-not (Test-Path $uf)) { New-Item -ItemType Directory -Path $uf -Force | Out-Null }
                $sh = New-Object -ComObject WScript.Shell
                $ln = $sh.CreateShortcut((Join-Path $Desktop "Mes fichiers - $targetUser.lnk"))
                $ln.TargetPath="C:\Windows\explorer.exe"; $ln.Arguments="`"$uf`""; $ln.WorkingDirectory="C:\Windows"
                $ln.IconLocation="shell32.dll,4"; $ln.Save()
                [Runtime.InteropServices.Marshal]::ReleaseComObject($sh)|Out-Null
            }
            UI-Done "Raccourci Mes fichiers"; Log-File "OK raccourci"
        } catch { UI-Fail "Raccourci Mes fichiers"; Log-File "ECHEC raccourci $($_.Exception.Message)" }
    }
    UI-Prog 100
    $StatusText.Text = "Termine ! Tu peux fermer."; $StatusText.Foreground=[System.Windows.Media.Brushes]::Green
    $StatusText.FontWeight=[System.Windows.FontWeights]::Bold; $BtnDone.Visibility="Visible"
    Log-File "=== Fin ==="
})

$BtnDone.Add_Click({ $Window.Close() })
$null = $Window.ShowDialog()
