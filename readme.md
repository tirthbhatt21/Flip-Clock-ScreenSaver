# FlipClock Screensaver

A minimalist split-flap digital clock screensaver for Windows 10 and Windows 11.

## Welcome

Thank you for trying **FlipClock Screensaver**!

FlipClock transforms your display into a clean, animated split-flap clock while your computer is idle.

## What's included

The distribution folder contains:

```text
FlipClockScreensaver-v1.0/
├── FlipClockScreensaver.scr
├── Install.bat
├── Uninstall.bat
└── README.md
```

- **FlipClockScreensaver.scr** — The screensaver application.
- **Install.bat** — Installs and registers the screensaver.
- **Uninstall.bat** — Removes the installed screensaver.
- **README.md** — User instructions and support information.

## System requirements

- Windows 10 or Windows 11 (64-bit).
- .NET 9 Desktop Runtime (x64).
- Administrator permission for installation and uninstallation.
- Internet access only if the required .NET runtime needs to be downloaded.

## Installation

1. Download and extract the FlipClock Screensaver package.
2. Make sure `FlipClockScreensaver.scr` and `Install.bat` are in the same folder.
3. Right-click `Install.bat`.
4. Select **Run as administrator**.
5. Approve the Windows User Account Control (UAC) prompt.
6. The installer checks for the required .NET runtime and installs FlipClock.
7. Windows Screen Saver Settings opens automatically.

Once installation finishes:

1. Select **FlipClockScreensaver** from the Screen saver list.
2. Choose your preferred wait time.
3. Click **Apply**.
4. Click **OK**.

If the required .NET 9 Desktop Runtime is missing, the installer opens the official Microsoft download page:

https://dotnet.microsoft.com/en-us/download/dotnet/9.0

Install the .NET 9 Desktop Runtime (x64), then run the installer again.

## Configure FlipClock

1. Press `Windows + R`.
2. Enter:

   ```text
   control desk.cpl,,@screensaver
   ```

3. Press Enter.
4. Select **FlipClockScreensaver**.
5. Click **Settings...**.
6. Adjust your preferred clock options.
7. Click **Save**.

Available options may include:

- 12-hour or 24-hour time format.
- Show or hide seconds.
- Show or hide AM/PM.
- Show or hide the date.
- Clock size.
- Display brightness.
- Flip animation duration.
- Multiple-monitor display.

## Preview and use

To preview the screensaver:

1. Open Windows Screen Saver Settings.
2. Select **FlipClockScreensaver**.
3. Click **Preview**.

To launch it manually, open PowerShell and run:

```powershell
& "$env:WINDIR\System32\FlipClockScreensaver.scr" /s
```

Move the mouse, click, or press a key to exit fullscreen mode.

## Uninstallation

1. Open the folder containing `Uninstall.bat`.
2. Right-click `Uninstall.bat`.
3. Select **Run as administrator**.
4. Approve the User Account Control prompt.
5. The uninstaller removes FlipClock from your system.

Your personal clock preferences are preserved after uninstallation.

To remove your saved preferences and logs as well, delete:

```text
%LOCALAPPDATA%\FlipClockScreensaver
```

## Troubleshooting

### FlipClock does not appear in the Screen Saver list

- Confirm that installation completed successfully.
- Check that `C:\Windows\System32\FlipClockScreensaver.scr` exists.
- Close and reopen Windows Screen Saver Settings.
- Run `Install.bat` again as administrator.

### The Settings button does not open

Make sure FlipClock is selected in the Screen Saver list.

You can also test the settings window using PowerShell:

```powershell
& "$env:WINDIR\System32\FlipClockScreensaver.scr" /c
```

### The screensaver does not start

- Confirm FlipClock is selected.
- Check that the screen saver wait time is greater than zero.
- Try the Preview option.
- Confirm that .NET 9 Desktop Runtime (x64) is installed.

### The installer reports that .NET is missing

Download and install the .NET 9 Desktop Runtime (x64):

https://dotnet.microsoft.com/en-us/download/dotnet/9.0

Then run `Install.bat` again.

### Where can I find application logs?

Application logs and saved preferences are stored locally at:

```text
%LOCALAPPDATA%\FlipClockScreensaver
```

## Privacy

FlipClock stores its display preferences locally on your Windows computer.

- No online account is required.
- No email address is required.
- Your clock preferences remain on your computer.
- The application does not require an online connection for normal operation.

## Support

For assistance, contact the person or organization that provided this FlipClock Screensaver package.

When reporting an issue, include your Windows version, a description of the problem, and any displayed error message.

---

**FlipClock Screensaver**

Thank you for using FlipClock!