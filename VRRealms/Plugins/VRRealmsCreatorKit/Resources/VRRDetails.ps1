<#
    VRRDetails.ps1 - changes what a published Workshop item SAYS, with no new upload of its files:
    title, description, preview picture, who can see it, tags. Runs in a short-lived process of its own.

    WHY A SEPARATE PROCESS
    The same reason as VRRTagger.ps1: SteamAPI_Init() registers the calling process as playing the game.
    Inside the Unreal editor that shows the creator as "Playing VR Realms", and pressing Stop in Steam would
    close the editor with unsaved work in it. Out here Steam sees this script for a few seconds.

    THE REQUEST is a small JSON file (so titles and descriptions need no quoting on a command line):
      { "title": "...", "description": "...", "preview": "C:\\...\\cover.jpg", "visibility": 0,
        "changeNote": "...", "tags": ["Map", "Social Hub"] }
    A field that is missing or null is left as it is on Steam. visibility: 0 public, 1 friends only, 2 hidden.

    OUTPUT CONTRACT - the kit parses these lines, the same names as VRRTagger.ps1:
      VRRTAG_STEAMID=<id>     who Steam was signed in as
      VRRTAG_RESULT=<n>       Steam EResult. 1 = OK. 0 = never got far enough to have one
      VRRTAG_EULA=<0|1>       1 = the account has not accepted the Workshop legal agreement
      VRRTAG_ERROR=<text>     one line, only on failure
#>
param(
    [Parameter(Mandatory = $true)] [uint64] $ItemId,
    [Parameter(Mandatory = $true)] [string] $Request,
    [uint32] $AppId = 2964550,
    [string] $EngineDir
)

$ErrorActionPreference = 'Stop'

function Fail($msg, $result = 0) {
    Write-Output "VRRTAG_RESULT=$result"
    Write-Output "VRRTAG_EULA=0"
    Write-Output "VRRTAG_ERROR=$msg"
    exit 1
}

if (-not (Test-Path -LiteralPath $Request)) { Fail "The request file is missing." }
$req = Get-Content -LiteralPath $Request -Raw -Encoding UTF8 | ConvertFrom-Json

if (-not $EngineDir) { $EngineDir = "C:\Program Files\Epic Games\UE_5.8\Engine" }
$dll = $null
foreach ($v in @('Steamv164','Steamv162','Steamv157','Steamv153')) {
    $c = Join-Path $EngineDir "Binaries\ThirdParty\Steamworks\$v\Win64\steam_api64.dll"
    if (Test-Path -LiteralPath $c) { $dll = $c; break }
}
if (-not $dll) { Fail "steam_api64.dll not found under $EngineDir" }

$work = Join-Path $env:TEMP ("vrrdetails-" + [guid]::NewGuid().ToString('N').Substring(0,8))
New-Item -ItemType Directory -Path $work -Force | Out-Null
try {
    Copy-Item -LiteralPath $dll -Destination (Join-Path $work 'steam_api64.dll') -Force
    Set-Content -Path (Join-Path $work 'steam_appid.txt') -Value "$AppId" -Encoding ascii -NoNewline
    $env:SteamAppId  = "$AppId"
    $env:SteamGameId = "$AppId"
    [Environment]::CurrentDirectory = $work

    Add-Type -TypeDefinition @"
using System;
using System.Text;
using System.Runtime.InteropServices;
public static class SteamFlatDetails
{
    [DllImport("kernel32.dll", CharSet = CharSet.Unicode, SetLastError = true)]
    [return: MarshalAs(UnmanagedType.Bool)]
    public static extern bool SetDllDirectory(string lpPathName);

    [DllImport("steam_api64.dll", CallingConvention = CallingConvention.Cdecl)]
    public static extern int SteamAPI_InitFlat(StringBuilder pOutErrMsg);
    [DllImport("steam_api64.dll", CallingConvention = CallingConvention.Cdecl)]
    public static extern void SteamAPI_Shutdown();
    [DllImport("steam_api64.dll", CallingConvention = CallingConvention.Cdecl)]
    public static extern void SteamAPI_RunCallbacks();
    [DllImport("steam_api64.dll", CallingConvention = CallingConvention.Cdecl)]
    public static extern IntPtr SteamAPI_SteamUGC_v021();
    [DllImport("steam_api64.dll", CallingConvention = CallingConvention.Cdecl)]
    public static extern IntPtr SteamAPI_SteamUtils_v010();
    [DllImport("steam_api64.dll", CallingConvention = CallingConvention.Cdecl)]
    public static extern IntPtr SteamAPI_SteamUser_v023();
    [DllImport("steam_api64.dll", CallingConvention = CallingConvention.Cdecl)]
    public static extern ulong SteamAPI_ISteamUser_GetSteamID(IntPtr self);
    [DllImport("steam_api64.dll", CallingConvention = CallingConvention.Cdecl)]
    public static extern ulong SteamAPI_ISteamUGC_StartItemUpdate(IntPtr self, uint appId, ulong fileId);

    // Text goes to Steam as UTF-8, handed over as a pointer: LPStr would turn every letter outside
    // the PC's own code page into a question mark. A C++ bool is ONE byte, hence I1.
    [DllImport("steam_api64.dll", CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool SteamAPI_ISteamUGC_SetItemTitle(IntPtr self, ulong h, IntPtr utf8);
    [DllImport("steam_api64.dll", CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool SteamAPI_ISteamUGC_SetItemDescription(IntPtr self, ulong h, IntPtr utf8);
    [DllImport("steam_api64.dll", CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool SteamAPI_ISteamUGC_SetItemPreview(IntPtr self, ulong h, IntPtr utf8);
    [DllImport("steam_api64.dll", CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool SteamAPI_ISteamUGC_SetItemVisibility(IntPtr self, ulong h, int visibility);
    [DllImport("steam_api64.dll", CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool SteamAPI_ISteamUGC_SetItemTags(IntPtr self, ulong h, IntPtr pTags, [MarshalAs(UnmanagedType.I1)] bool allowAdmin);
    [DllImport("steam_api64.dll", CallingConvention = CallingConvention.Cdecl)]
    public static extern ulong SteamAPI_ISteamUGC_SubmitItemUpdate(IntPtr self, ulong h, IntPtr utf8Note);
    [DllImport("steam_api64.dll", CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool SteamAPI_ISteamUtils_IsAPICallCompleted(IntPtr self, ulong call, [MarshalAs(UnmanagedType.I1)] ref bool failed);
    [DllImport("steam_api64.dll", CallingConvention = CallingConvention.Cdecl)]
    [return: MarshalAs(UnmanagedType.I1)]
    public static extern bool SteamAPI_ISteamUtils_GetAPICallResult(IntPtr self, ulong call, IntPtr cb, int cbSize, int expected, [MarshalAs(UnmanagedType.I1)] ref bool failed);

    public static IntPtr Utf8(string s)
    {
        byte[] bytes = Encoding.UTF8.GetBytes(s ?? "");
        IntPtr p = Marshal.AllocHGlobal(bytes.Length + 1);
        Marshal.Copy(bytes, 0, p, bytes.Length);
        Marshal.WriteByte(p, bytes.Length, 0);
        return p;
    }
}
"@

    [void][SteamFlatDetails]::SetDllDirectory($work)

    $err = New-Object System.Text.StringBuilder 1024
    if ([SteamFlatDetails]::SteamAPI_InitFlat($err) -ne 0) {
        Fail ("Steam is not running, or is signed into an account that does not own the game. " + ($err.ToString() -replace '\r?\n',' '))
    }

    try {
        $user  = [SteamFlatDetails]::SteamAPI_SteamUser_v023()
        $ugc   = [SteamFlatDetails]::SteamAPI_SteamUGC_v021()
        $utils = [SteamFlatDetails]::SteamAPI_SteamUtils_v010()
        if ($ugc -eq [IntPtr]::Zero -or $utils -eq [IntPtr]::Zero) { Fail "Steam did not return the UGC interface." }

        $me = [SteamFlatDetails]::SteamAPI_ISteamUser_GetSteamID($user)
        Write-Output "VRRTAG_STEAMID=$me"

        $h = [SteamFlatDetails]::SteamAPI_ISteamUGC_StartItemUpdate($ugc, $AppId, $ItemId)
        if ($h -eq 0) { Fail "Steam refused to start an update for item $ItemId." }

        $sent = @()
        if ($null -ne $req.title -and "$($req.title)".Trim() -ne '') {
            if (-not [SteamFlatDetails]::SteamAPI_ISteamUGC_SetItemTitle($ugc, $h, [SteamFlatDetails]::Utf8("$($req.title)"))) { Fail "Steam did not take the title (too long?)." }
            $sent += 'title'
        }
        if ($null -ne $req.description) {
            if (-not [SteamFlatDetails]::SteamAPI_ISteamUGC_SetItemDescription($ugc, $h, [SteamFlatDetails]::Utf8("$($req.description)"))) { Fail "Steam did not take the description (too long?)." }
            $sent += 'description'
        }
        if ($null -ne $req.preview -and "$($req.preview)".Trim() -ne '') {
            if (-not (Test-Path -LiteralPath "$($req.preview)")) { Fail "The preview picture was not found: $($req.preview)" }
            if (-not [SteamFlatDetails]::SteamAPI_ISteamUGC_SetItemPreview($ugc, $h, [SteamFlatDetails]::Utf8("$($req.preview)"))) { Fail "Steam did not take the preview picture." }
            $sent += 'picture'
        }
        if ($null -ne $req.visibility -and [int]$req.visibility -ge 0 -and [int]$req.visibility -le 3) {
            if (-not [SteamFlatDetails]::SteamAPI_ISteamUGC_SetItemVisibility($ugc, $h, [int]$req.visibility)) { Fail "Steam did not take the visibility." }
            $sent += 'who can see it'
        }
        $tags = @($req.tags | Where-Object { $_ -and "$_".Trim() -ne '' } | ForEach-Object { "$_".Trim() })
        if ($tags.Count -gt 0) {
            $ptrs = @()
            foreach ($t in $tags) { $ptrs += [Runtime.InteropServices.Marshal]::StringToHGlobalAnsi($t) }
            $arr = [Runtime.InteropServices.Marshal]::AllocHGlobal([IntPtr]::Size * $ptrs.Count)
            for ($i = 0; $i -lt $ptrs.Count; $i++) { [Runtime.InteropServices.Marshal]::WriteIntPtr($arr, $i * [IntPtr]::Size, $ptrs[$i]) }
            $struct = [Runtime.InteropServices.Marshal]::AllocHGlobal(16)
            [Runtime.InteropServices.Marshal]::WriteIntPtr($struct, 0, $arr)
            [Runtime.InteropServices.Marshal]::WriteInt32($struct, 8, $ptrs.Count)
            [Runtime.InteropServices.Marshal]::WriteInt32($struct, 12, 0)
            if (-not [SteamFlatDetails]::SteamAPI_ISteamUGC_SetItemTags($ugc, $h, $struct, $false)) { Fail "Steam rejected the tag list. Usually one of the tags is not defined for this app on Steamworks." }
            $sent += 'tags'
        }
        if ($sent.Count -eq 0) { Fail "There was nothing to change." }

        $note = if ($null -ne $req.changeNote) { "$($req.changeNote)" } else { "" }
        $call = [SteamFlatDetails]::SteamAPI_ISteamUGC_SubmitItemUpdate($ugc, $h, [SteamFlatDetails]::Utf8($note))
        if ($call -eq 0) { Fail "Steam refused to submit the change." }

        $buf = [Runtime.InteropServices.Marshal]::AllocHGlobal(16)
        $failed = $false
        $deadline = (Get-Date).AddSeconds(90)
        while ((Get-Date) -lt $deadline) {
            [SteamFlatDetails]::SteamAPI_RunCallbacks()
            if ([SteamFlatDetails]::SteamAPI_ISteamUtils_IsAPICallCompleted($utils, $call, [ref]$failed)) {
                if (-not [SteamFlatDetails]::SteamAPI_ISteamUtils_GetAPICallResult($utils, $call, $buf, 16, 3404, [ref]$failed)) {
                    Fail "Steam lost the result of the change. Look at the item on Steam to see whether it changed."
                }
                $res  = [Runtime.InteropServices.Marshal]::ReadInt32($buf, 0)
                $eula = [Runtime.InteropServices.Marshal]::ReadByte($buf, 4)
                Write-Output "VRRTAG_RESULT=$res"
                Write-Output "VRRTAG_EULA=$eula"
                if ($res -eq 1) { Write-Output ("  Changed on Steam: " + ($sent -join ', ')) }
                exit 0
            }
            Start-Sleep -Milliseconds 150
        }
        Fail "Timed out waiting for Steam to confirm the change." 16
    }
    finally {
        [SteamFlatDetails]::SteamAPI_Shutdown()
    }
}
finally {
    Remove-Item $work -Recurse -Force -ErrorAction SilentlyContinue
}
