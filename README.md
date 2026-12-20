# Auto Power Mode Switcher

Small Powershell script that changes power mode for chosen processes.
Default has switch from "Best Power Efficiency" to "Balanced". Code for "Best Performance" is ded574b5-45a0-4f42-8737-46345c09c238

> **Note:** I vibe coded ts with Claude. I use it myself and should be good. I'm not liable for anything that happens when using it. Do whatever you want with it. Use at your own risk. I just needed this automation and couldn't find it on here. Enjoy :)

## Setup

1. Save `auto-power-mode.ps1` somewhere permanent (for example, `C:\Scripts\auto-power-mode.ps1`).
2. Open it and replace `"MyGame"` and `"AnotherGame"` in `$games` with the process names you want (however they appear in Task Manager's **Details** tab, without `.exe`).
3. Create the scheduled task in PowerShell or Command Prompt (update the path if you saved the file somewhere else):
   ```powershell
   schtasks /create /tn "auto-power-mode" /tr "powershell -WindowStyle Hidden -ExecutionPolicy Bypass -File C:\Scripts\auto-power-mode.ps1" /sc onlogon

4. Go to Task Scheduler and double click on the auto-power-mode task. Make sure all conditions are unchecked in Conditions tab. Go to Triggers tab and click New. Select "On workstation unlock" (Or really whatever you want it to start running based off of. This one works best for me).
5. If you want to undo everything, close the terminal window (if open), delete the auto-power-mode task in Task Scheduler (or run schtasks /delete /tn "auto-power-mode" /f), and set your power mode back in Settings > System > Power & battery.

> **Note:** There will be a little terminal thing on your taskbar. DO NOT close it unless you want to stop the process. Also idk how it works swapping between battery and AC power, but regardless, whenever unplugged, it should work.

If you got questions lmk
