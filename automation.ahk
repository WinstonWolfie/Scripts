#Requires Autohotkey v2.0

#Include capslock.ahk
#Include anki.ahk

#HotIf
#f::{
  path15 := "C:\Program Files\Everything 1.5a\Everything.exe"
  path := "C:\Program Files\Everything\Everything.exe"

  if FileExist(path15) {
    targetPath := path15
    targetWinClass := "ahk_class EVERYTHING_1.5_FRAME"
  } else if FileExist(path) {
    targetPath := path
    targetWinClass := "ahk_class EVERYTHING"
  } else {
    MsgBox("Everything is not found.", "Error", 48)
    return
  }

  if WinExist(targetWinClass) {
    if WinActive(targetWinClass) {
      WinMinimize(targetWinClass)
    } else {
      WinActivate(targetWinClass)
    }
  } else {
    Run('"' targetPath '"')
  }
}

!+v::{
  clipSaved := ClipboardAll()
  A_Clipboard := A_Clipboard
  Send "^v"
  Sleep 100
  A_Clipboard := clipSaved
}
