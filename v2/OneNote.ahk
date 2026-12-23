; OneNote の上下移動
OneNoteArrow(key) {
    DllCall("keybd_event", "UChar", key, "UChar", 0, "UInt", 0, "UPtr", 0)
    DllCall("keybd_event", "UChar", key, "UChar", 0, "UInt", 2, "UPtr", 0)
}

#HotIf WinActive("ahk_class Framework::CFrame")
F13 & i::OneNoteArrow(0x26)
F14 & p::OneNoteArrow(0x26)
sc79 & p::OneNoteArrow(0x26)
vkEB & p::OneNoteArrow(0x26)
F13 & k::OneNoteArrow(0x28)
F14 & vkBA::OneNoteArrow(0x28)
sc79 & vkBA::OneNoteArrow(0x28)
vkEB & vkBA::OneNoteArrow(0x28)
#HotIf
