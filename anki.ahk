#HotIf WinActive("ahk_exe Anki.exe")
$^v::{
  txt := A_Clipboard
  if !txt
    return

  ; Replace $$...$$ with \[...\]
  replaced := RegExReplace(txt, "\$\$([^$]+?)\$\$", "\[$1\]")
  ; Replace $...$ with \(...\)
  replaced := RegExReplace(replaced, "\$([^\$]+?)\$", "\($1\)")

  if (replaced != txt) {
    result := MsgBox("Do you want to replace LaTeX $ and $$ with MathJax \( \) and \[ \]?", "Confirm", "YesNo")
  } else {
    Send "^v"
    return
  }

  if (result = "Yes") {
    clipSaved := ClipboardAll()
    A_Clipboard := replaced
    Send "^v"
    Sleep 100
    A_Clipboard := clipSaved
  } else {
    Send "^v"
  }
}
