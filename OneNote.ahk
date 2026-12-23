;----------------------------
;Onenote Arrow Up
;----------------------------
OnenoteArrowUp:
    DllCall("keybd_event", "UChar", 0x26, "UChar", 0, "UInt", 0, "UInt", 0)
    DllCall("keybd_event", "UChar", 0x26, "UChar", 0, "UInt", 2, "UInt", 0)
Return


;----------------------------
;Onenote Arrow Down
;----------------------------
OnenoteArrowDown:
    DllCall("keybd_event", "UChar", 0x28, "UChar", 0, "UInt", 0, "UInt", 0)
    DllCall("keybd_event", "UChar", 0x28, "UChar", 0, "UInt", 2, "UInt", 0)
Return
;----------------------------


;OneNote
SetTitleMatchMode,2
#IfWinActive, ahk_class Framework::CFrame
; F13 + I
 F13 & i::
; F14 + P
 F14 & p::
; 変換 + P
 sc79 & p::
; 無変換 + P
 vkEB & p::
    Gosub, OnenoteArrowUp
    return
; F13 + K
 F13 & k::
; F14 + セミコロン
 F14 & vkBA::
; 変換 + セミコロン
 sc79 & vkBA::
; 無変換 + セミコロン
 vkEB & vkBA::
    Gosub, OnenoteArrowDown
    return
#IfWinActive
