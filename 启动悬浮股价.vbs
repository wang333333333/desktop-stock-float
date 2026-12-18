' Floating quote launcher - silent start (no console window)
Option Explicit
Dim sh, fso, base, script, ps, cmd

Set sh  = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")

base   = fso.GetParentFolderName(WScript.ScriptFullName)
script = base & "\stock_float.ps1"
ps     = sh.ExpandEnvironmentStrings("%SystemRoot%") & "\System32\WindowsPowerShell\v1.0\powershell.exe"

If Not fso.FileExists(script) Then
    MsgBox "stock_float.ps1 was not found in:" & vbCrLf & vbCrLf & base & vbCrLf & vbCrLf & _
           "Keep all files of this package in the same folder.", 16, "Floating Quote"
    WScript.Quit 1
End If

If Not fso.FileExists(ps) Then
    MsgBox "Windows PowerShell was not found on this computer." & vbCrLf & _
           "This tool requires Windows 10 / 11.", 16, "Floating Quote"
    WScript.Quit 1
End If

cmd = """" & ps & """ -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File """ & script & """"

On Error Resume Next
sh.Run cmd, 0, False
If Err.Number <> 0 Then
    MsgBox "Failed to start:" & vbCrLf & Err.Description & vbCrLf & vbCrLf & _
           "Try running the .bat file instead to see the error message.", 16, "Floating Quote"
End If
