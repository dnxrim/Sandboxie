Unofficial build of Sandboxie Classic, based on
https://github.com/sandboxie-plus/Sandboxie (GPLv3, see LICENSE.TXT).
Not made or supported by the Sandboxie project.
Source: https://github.com/dnxrim/Sandboxie (branch "classic")

Sandboxie-Classic-Signed-<version>.zip
  Official signed files, including the Microsoft-signed SbieDrv.sys.
  Only Start.exe is replaced: it no longer shows the support reminder.
  SbieCtrl.exe is the official one. To stop its update check:
  SbieIni.exe set UserSettings_XXXXXXXX SbieCtrl_NextUpdateCheck -1

Sandboxie-Start-<version>.zip
  Only the changed Start.exe.

Sandboxie-SbieCtrl-NoUpdate-<version>.zip
  SbieCtrl.exe without the update check code. It is not signed by the
  Sandboxie project, so with the official driver it cannot show
  Sandboxie messages (SBIExxxx), prompt for immediate file recovery,
  or pause forced programs.

Certificate checks and supporter-only features are unchanged.
