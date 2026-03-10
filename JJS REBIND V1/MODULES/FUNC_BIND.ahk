#Requires AutoHotkey v2.0

#Include FUNC_GENERAL.ahk

;Config
global RebindOn := true
global UseBlackFlash := true
global Character := IniRead(ConfigPath, "Global", "CurrentCharacter")
ToggleState := RebindOn ? "On" : "Off"

;Binds1
Attack1Key := "q"
Attack2Key := "Mbutton"
Attack3Key := "e"
Attack4Key := "f"

BlackFlashKey := "Xbutton2"
BlackFlashCoolDown := 700

BlackFlashTool := 2

;Additonal Binds
Speical := "r"
SpecialBindTo := "Xbutton1"

BlockKey := "Rbutton"
DashKey := "LCtrl"

RunCheck(State){
    ; Attack binds
    Hotkey "*$" . Attack1Key, Attack1Down, State
    Hotkey "*$" . Attack1Key . " Up", Attack1Up, State
    Hotkey "*$" . Attack2Key, Attack2, State
    Hotkey "*$" . Attack3Key, Attack3Down, State
    Hotkey "*$" . Attack3Key . " Up", Attack3Up, State
    Hotkey "*$" . Attack4Key, Attack4, State
    
    ; Dash Rebind
    Hotkey "*$" . DashKey, Dash, State

    ; BLock Rebind
    Hotkey "*$" . BlockKey, BlockDown, State
    Hotkey "*$" . BlockKey . " Up", BlockUp, State

    ; Additonal Binds
    Hotkey "~*$" . SpecialBindTo, spec, State
    Hotkey "*$" . BlackFlashKey, BlackFlash, State
}

RebindCheck(Char){
    global Attack1Key, Attack2Key, Attack3Key, Attack4Key, BlackFlashTool, BlackFlashCoolDown
    if Char = "Todo" {
        Attack1Key := "q"
        Attack2Key := "Mbutton"
        Attack3Key := "e"
        Attack4Key := "f"
        BlackFlashTool := 2
        BlackFlashCoolDown := 700
        OVERLAY_NEW(IMG . "\Todo.png")
    }
    else if Char == "Default" {
        Attack1Key := "q"
        Attack2Key := "e"
        Attack3Key := "Mbutton"
        Attack4Key := "f"
        BlackFlashTool := 3
        BlackFlashCoolDown := 306.7
        OVERLAY_NEW(IMG . "\Default.png")
    }
    else if Char == "Choso" {
        Attack1Key := "Mbutton"
        Attack2Key := "q"
        Attack3Key := "f"
        Attack4Key := "e"
        OVERLAY_NEW(IMG . "\Choso.png")
    }
    else if Char == "Yuki" {
        Attack1Key := "Mbutton"
        Attack2Key := "q"
        Attack3Key := "e"
        Attack4Key := "f"
        OVERLAY_NEW(IMG . "\Yuki.png")
    }
    else If Char == "Yuji" {
        Attack1Key := "q"
        Attack2Key := "e"
        Attack3Key := "Mbutton"
        Attack4Key := "f"
        BlackFlashTool := 3
        BlackFlashCoolDown := 306.7
        OVERLAY_NEW(IMG . "\Yuji.png")
    }
    else If Char == "Naoya"{
        Attack1Key := "Mbutton"
        Attack2Key := "f"
        Attack3Key := "q"
        Attack4Key := "e"
        OVERLAY_NEW(IMG . "\Naoya.png")
    }
    else If Char == "Mahito"{
        Attack1Key := "q"
        Attack2Key := "e"
        Attack3Key := "Mbutton"
        Attack4Key := "f"
        BlackFlashTool := 3
        BlackFlashCoolDown := 306.7
        OVERLAY_NEW(IMG . "\Mahito.png")
    }
    else If Char == "Charles"{
        Attack1Key := "q"
        Attack2Key := "e"
        Attack3Key := "f"
        Attack4Key := "Mbutton"
        OVERLAY_NEW(IMG . "\Charles.png")
    }

}

; Keybinds
Attack1Down(N){
    SendInput("{1 down}")
}
Attack1Up(N){
    SendInput("{1 up}")
}
Attack2(N){
    HoldKey(30, 2)
}
Attack3Down(N){
     SendInput("{3 Down}")
}
Attack3Up(N){
    SendInput("{3 up}")
}
Attack4(N){
    HoldKey(30, 4)
}
BlockUp(N){
    global SFX
    Send("{f up}")
}
BlockDown(N){
    global SFX
    Send("{f down}")
    RandP := Random(95,105)/100
    PlaySoundAsync(SFX . "\Parry.mp3", 0.7, RandP)
}
Dash(N){
    HoldKey(30, "q")
}
BlackFlash(N){
    HoldKey(30, BlackFlashTool)
    Sleep(BlackFlashCoolDown)
    PlaySoundAsync(SFX . "\PARRY+.mp3" , 0.5, 1)
    HoldKey(30, BlackFlashTool)
}
spec(N){
    HoldKey(30, "Space")
    HoldKey(1, "Lbutton")
}

