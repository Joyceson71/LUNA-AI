param([switch]$Lines)
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Speech
$speaker = New-Object System.Speech.Synthesis.SpeechSynthesizer
try {
    $voice = $speaker.GetInstalledVoices() | Where-Object { $_.Enabled -and $_.VoiceInfo.Gender -eq 'Female' } | Select-Object -First 1
    if (-not $voice) { throw 'Install a female Windows speech voice in Settings > Time & language > Speech.' }
    $speaker.SelectVoice($voice.VoiceInfo.Name)
    [Console]::InputEncoding = [Text.UTF8Encoding]::new($false)
    if ($Lines) {
        while ($null -ne ($line = [Console]::In.ReadLine())) {
            if ($line.Trim()) { $speaker.Speak($line) }
        }
    } else {
        $speaker.Speak([Console]::In.ReadToEnd())
    }
} finally {
    $speaker.Dispose()
}
