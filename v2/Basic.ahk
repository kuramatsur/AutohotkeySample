#Include IMEv2.ahk

; IMPORTANT INFO ABOUT GETTING STARTED: Lines that start with a
; semicolon, such as this one, are comments.  They are not executed.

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
;F13 + [jilk] Cursor
;----------------------------

F13 & j::Left
F13 & i::Up
F13 & l::Right
F13 & k::Down

#HotIf GetKeyState(acc_key, "P")
F13 & j::Send "{Blind}{Alt up}{Home}{Alt down}"
F13 & i::Send "{Blind}{Alt up}{PgUp}{Alt down}"
F13 & l::Send "{Blind}{Alt up}{End}{Alt down}"
F13 & k::Send "{Blind}{Alt up}{PgDn}{Alt down}"
#HotIf  

F13 & h::Home
F13 & vkBA::End

F13 & u::PgUp
F13 & o::PgDn

F13 & p::BS
F13 & [::DEL

F13 & BS:: {
    SetKeyDelay(-1)
    Send "{Del}"
}
;----------------------------



;----------------------------
; 無変換 + [jilk] カーソル
;----------------------------
vkEB & j::Left
vkEB & i::Up
vkEB & l::Right
vkEB & k::Down

#HotIf GetKeyState(acc_key)
vkEB & j::Send "{Blind}{Alt up}{Home}{Alt down}"
vkEB & i::Send "{Blind}{Alt up}{PgUp}{Alt down}"
vkEB & l::Send "{Blind}{Alt up}{End}{Alt down}"
vkEB & k::Send "{Blind}{Alt up}{PgDn}{Alt down}"
#HotIf

vkEB & h::Home
vkEB & vkBA::End

vkEB & u::PgUp
vkEB & o::PgDn

vkEB & p::BS
vkEB & [::DEL

vkEB & BS:: {
    SetKeyDelay(-1)
    Send "{Del}"
}

vkEB & vkDE::Enter
;----------------------------



;----------------------------
;F14 + [lp';] Cursor
;----------------------------
F14 & l::Left
F14 & p::Up
F14 & vkDE::Right
F14 & vkBA::Down

#HotIf GetKeyState(acc_key, "P")
F14 & l::Send "{Blind}{Alt up}{Home}{Alt down}"
F14 & p::Send "{Blind}{Alt up}{PgUp}{Alt down}"
F14 & vkDE::Send "{Blind}{Alt up}{End}{Alt down}"
F14 & vkBA::Send "{Blind}{Alt up}{PgDn}{Alt down}"
#HotIf

F14 & k::Home
F14 & vkDC::End

F14 & o::PgUp
F14 & [::PgDn

F14 & ]::BS
F14 & sc07d::DEL

F14 & BS:: {
    SetKeyDelay(-1)
    Send "{Del}"
}
;----------------------------



;----------------------------
; 変換 + [lp';] カーソル
;----------------------------
sc79 & l::Left
sc79 & p::Up
sc79 & vkDE::Right
sc79 & vkBA::Down

#HotIf GetKeyState(acc_key)
sc79 & l::Send "{Blind}{Alt up}{Home}{Alt down}"
sc79 & p::Send "{Blind}{Alt up}{PgUp}{Alt down}"
sc79 & vkDE::Send "{Blind}{Alt up}{End}{Alt down}"
sc79 & vkBA::Send "{Blind}{Alt up}{PgDn}{Alt down}"
#HotIf

sc79 & k::Home
sc79 & vkDC::End

sc79 & o::PgUp
sc79 & [::PgDn

sc79 & ]::BS
sc79 & sc07d::DEL

sc79 & BS:: {
    SetKeyDelay(-1)
    Send "{Del}"
}
;----------------------------



;----------------------------
;SHIFT + BS Delete
;----------------------------
SHIFT & BS:: {
    SetKeyDelay(-1)
    Send "{Del}"
}
;----------------------------


;----------------------------
;F13 IME
;----------------------------
F13 & Space::F15

; Toggle IME with F15.
F15:: {
	IME_SET(!IME_GET())
}
;----------------------------


;----------------------------
;F13 + WIN Key Emulate
;----------------------------
F13::LWin
F13 & e:: {
    SetKeyDelay(-1)
    Send "#e"
}
F13 & x:: {
    SetKeyDelay(-1)
    Send "#x"
}
F13 & r:: {
    SetKeyDelay(-1)
    Send "#r"
}
F13 & n:: {
    SetKeyDelay(-1)
    Send "#!n"
}
F13 & v:: {
    SetKeyDelay(-1)
    Send "#v"
}
F13 & Tab:: {
    SetKeyDelay(-1)
    Send "#{Tab}"
}

#HotIf GetKeyState("Shift")
F13 & s:: {
    SetKeyDelay(-1)
    Send "+#s"
}
#HotIf
;----------------------------




;----------------------------
;Options+用?
;----------------------------
#F7::WinClose("A")

;----------------------------
