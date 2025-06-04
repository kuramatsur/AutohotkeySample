; IMPORTANT INFO ABOUT GETTING STARTED: Lines that start with a
; semicolon, such as this one, are comments.  They are not executed.

; This script has a special filename and path because it is automatically
; launched when you run the program directly.  Also, any text file whose
; name ends in .ahk is associated with the program, which means that it
; can be launched simply by double-clicking it.  You can have as many .ahk
; files as you want, located in any folder.  You can also run more than
; one ahk file simultaneously and each will get its own tray icon.

; SAMPLE HOTKEYS: Below are two sample hotkeys.  The first is Win+Z and it
; launches a web site in the default browser.  The second is Control+Alt+N
; and it launches a new Notepad window (or activates an existing one).  To
; try out these hotkeys, run AutoHotkey again, which will load this file.


; Note: From now on whenever you run AutoHotkey directly, this script
; will be loaded.  So feel free to customize it to suit your needs.

; Please read the QUICK-START TUTORIAL near the top of the help file.
; It explains how to perform common automation tasks such as sending
; keystrokes and mouse clicks.  It also explains more about hotkeys.

;+ 	Shift
;^ 	Control
;! 	Alt
;# 	Windowsロゴキー 

;# LifeBook
;## ChgKey
;  LWinkey	->	F13(0x64)
;  RWinkey	->	F14(0x65)
;  ひらがな	->	F14(0x65)
;  Caps		->	F15(0x66) 
;## PowerToy
;  F15		->	Alt+Kanji


;----------------------------
; ウィンドウを左端 <-> 中央 に移動
;----------------------------
WindowMoveLeft:
    SysGet, ScreenWidth, 16
    WinGetPos, x, y, w, h, A

    CenterX := (ScreenWidth - w) // 2

    if (x <= CenterX) {
        ; 中央より左 または 中央 → 左端へ
        NewX := 0
    } else {
        ; 中央より右 → 中央へ
        NewX := CenterX
    }

    WinMove, A, , NewX, y
Return


;----------------------------
; ウィンドウを右端 <-> 中央 に移動
;----------------------------
WindowMoveRight:
    SysGet, ScreenWidth, 16
    WinGetPos, x, y, w, h, A

    CenterX := (ScreenWidth - w) // 2
    RightX := ScreenWidth - w

    if (x < CenterX) {
        ; 中央より左 → 中央へ
        NewX := CenterX
    } else {
        ; 中央 または 中央より右 → 右端へ
        NewX := RightX
    }

    WinMove, A, , NewX, y
Return
;----------------------------


;----------------------------
; ウィンドウ高さ最大化
;----------------------------
MaximizeWindowHeight() {
    WinGet, hwnd, ID, A
    if !hwnd
        return

    ; 現在の状態を取得（0=通常,1=最小化,2=最大化）
    WinGet, state, MinMax, ahk_id %hwnd%

    ; モニターの作業領域高さを取得
    hMonitor := DllCall("MonitorFromWindow", "Ptr", hwnd, "UInt", 2, "Ptr")
    VarSetCapacity(mi, 40)
    NumPut(40, mi, 0, "UInt")  ; cbSize
    if !DllCall("GetMonitorInfo", "Ptr", hMonitor, "Ptr", &mi)
        return
    workTop    := NumGet(mi, 24, "Int")
    workBottom := NumGet(mi, 32, "Int")
    workHeight := workBottom - workTop

    ; 現在のウィンドウ位置／サイズ
    WinGetPos, x, y, w, h, ahk_id %hwnd%

    ; --- ① 通常状態 以外（最大化済みや最小化済み含む）は必ず Restore → 縦だけ最大化状態へ ---
    if (state != 0) {
        WinRestore, ahk_id %hwnd%
        return
    }

    ; --- ② 「縦だけ最大化済み」なら完全最大化 ---
    if (y = workTop && h = workHeight) {
        WinMaximize, ahk_id %hwnd%
        return
    }

    ; --- ③ 通常状態なら「縦だけ最大化」 ---
    newY := workTop
    newH := workHeight
    WinMove, ahk_id %hwnd%, , x, newY, w, newH
}
;----------------------------


;----------------------------
;Onenote Arrow Up
;----------------------------
OnenoteArrowUp:
    DllCall("keybd_event", "UChar", 0x26, "UChar", 0, "UInt", 0, "UInt", 0)  ; Upキー押下
    DllCall("keybd_event", "UChar", 0x26, "UChar", 0, "UInt", 2, "UInt", 0)  ; Upキー解放
Return
;----------------------------

;----------------------------
;Onenote Arrow Down
;----------------------------
OnenoteArrowDown:
    DllCall("keybd_event", "UChar", 0x28, "UChar", 0, "UInt", 0, "UInt", 0)  ; Downキー押下
    DllCall("keybd_event", "UChar", 0x28, "UChar", 0, "UInt", 2, "UInt", 0)  ; Downキー解放
Return
;----------------------------


acc_key := "Alt"

;----------------------------
;F13 [jilk] Cursor
;----------------------------
#If GetKeyState(acc_key, "P")
 F13 & j::Send {Blind}{Alt up}{Home}{Alt down}
 F13 & i::Send {Blind}{Alt up}{PgUp}{Alt down}
 F13 & l::Send {Blind}{Alt up}{End}{Alt down}
 F13 & k::Send {Blind}{Alt up}{PgDn}{Alt down}
#IF          

F13 & j::Left
F13 & i::Up
F13 & l::Right
F13 & k::Down

F13 & u::PgUp
F13 & h::PgDn

F13 & o::BS
F13 & p::DEL

F13 & BS::
	SetKeyDelay -1
	Send, {Del}
	return


;OneNote
SetTitleMatchMode,2
#IfWinActive, ahk_class Framework::CFrame
 F13 & i::
	Gosub, OnenoteArrowUp
	return
 F13 & k::
	GOsub, OnenoteArrowDown
	return
#IfWinActive

;----------------------------




;----------------------------
;F13 WIN Key Emulate
;----------------------------
F13::LWin
F13 & e::
	SetKeyDelay -1
	Send, #e
	return
F13 & x::
	SetKeyDelay -1
	Send, #x
	return
F13 & r::
	SetKeyDelay -1
	Send, #r
	return
F13 & n::
	SetKeyDelay -1
	Send, #!n
	return
F13 & v::
	SetKeyDelay -1
	Send, #v
	return
F13 & Tab::
	SetKeyDelay -1
	Send, #{Tab}
	return

;F13 & Up::
;	SetKeyDelay -1
;	Send, #{Up}
;	return

F13 & Up::
	SetKeyDelay -1
	MaximizeWindowHeight()
	return
F13 & Down::
	SetKeyDelay -1
	Send, #{Down}
	return
F13 & Left::
	Gosub, WindowMoveLeft
	return
F13 & Right::
	Gosub, WindowMoveRight
	return

#If GetKeyState("Shift")
 F13 & s::
	SetKeyDelay -1
	Send, +#s
	return

 ;shift+#+arrow
 F13 & Left::
	SetKeyDelay -1
	Send, +#{Left}
	return
 F13 & Right::
	SetKeyDelay -1
	Send, +#{Right}
	return
 F13 & Up::
	SetKeyDelay -1
	Send, +#{Up}
	return
 F13 & Down::
	SetKeyDelay -1
	Send, +#{Down}
	return
#IF
;----------------------------


;----------------------------
;F13 IME
;----------------------------
F13 & Space::F15
	return

;----------------------------


;----------------------------
;F14 [lp';] Cursor
;----------------------------
#If GetKeyState(acc_key)
 F14 & l::Send {Blind}{Alt up}{Home}{Alt down}
 F14 & p::Send {Blind}{Alt up}{PgUp}{Alt down}
 F14 & vkDE::Send {Blind}{Alt up}{End}{Alt down}
 F14 & vkBA::Send {Blind}{Alt up}{PgDn}{Alt down}
 return
#IF

F14 & l::Left
F14 & p::Up
F14 & vkDE::Right
F14 & vkBA::Down

F14 & o::PgUp
F14 & k::PgDn

F14 & [::BS
F14 & ]::DEL

F14 & BS::
	SetKeyDelay -1
	Send, {Del}
	return


;OneNote
SetTitleMatchMode,2
#IfWinActive, ahk_class Framework::CFrame
 F14 & p::
	Gosub, OnenoteArrowUp
	return

 F14 & vkBA::
	Gosub, OnenoteArrowDown
    	return
#IfWinActive
;----------------------------

;----------------------------
;変換 [lp';] Cursor
;----------------------------
#If GetKeyState(acc_key)
 sc79 & l::Send {Blind}{Alt up}{Home}{Alt down}
 sc79 & p::Send {Blind}{Alt up}{PgUp}{Alt down}
 sc79 & vkDE::Send {Blind}{Alt up}{End}{Alt down}
 sc79 & vkBA::Send {Blind}{Alt up}{PgDn}{Alt down}
 return
#IF

sc79 & l::Left
sc79 & p::Up
sc79 & vkDE::Right
sc79 & vkBA::Down

sc79 & o::PgUp
sc79 & k::PgDn

sc79 & [::BS
sc79 & ]::DEL

sc79 & BS::
	SetKeyDelay -1
	Send, {Del}
	return


;OneNote
SetTitleMatchMode,2
#IfWinActive, ahk_class Framework::CFrame
 sc79 & p::
	Gosub, OnenoteArrowUp
        return
 sc79 & vkBA::
	Gosub, OnenoteArrowDown
	return
#IfWinActive
;----------------------------
 
;----------------------------
;無変換 [ikjl] Cursor
;----------------------------
#If GetKeyState(acc_key)
 vkEB & j::Send {Blind}{Alt up}{Home}{Alt down}
 vkEB & i::Send {Blind}{Alt up}{PgUp}{Alt down}
 vkEB & l::Send {Blind}{Alt up}{End}{Alt down}
 vkEB & k::Send {Blind}{Alt up}{PgDn}{Alt down}
 return
#IF

vkEB & j::Left
vkEB & i::Up
vkEB & l::Right
vkEB & k::Down

vkEB & u::PgUp
vkEB & h::PgDn

vkEB & o::BS
vkEB & p::DEL

vkEB & BS::
	SetKeyDelay -1
	Send, {Del}
	return

vkEB & vkBA::Enter

;OneNote
SetTitleMatchMode,2
#IfWinActive, ahk_class Framework::CFrame
 vkEB & p::
	Gosub, OnenoteArrowUp
        return
 vkEB & vkBA::
	Gosub, OnenoteArrowDown
	return
#IfWinActive
;----------------------------




;----------------------------
;無変換 Window操作
;----------------------------
vkEB & Left::
	SetKeyDelay -1
	WinMaximize, A
	return
vkEB & Right::
	SetKeyDelay -1
	PostMessage, 274, 61472, 0, , A ;最小化
	return
;----------------------------

;----------------------------
;BS Delete
;----------------------------
SHIFT & BS::
	SetKeyDelay -1
	Send, {Del}
	return
;----------------------------


;----------------------------
;Options+用キー
;----------------------------
#F8::
	Gosub, WindowMoveLeft
return

#F9::
	Gosub, WindowMoveRight
return

#F10::
	MaximizeWindowHeight()
return
;----------------------------
