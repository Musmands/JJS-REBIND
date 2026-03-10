#Requires AutoHotkey v2.0
#SingleInstance Force

; Paths

ConfigPath := A_ScriptDir . "\Config.ini"
ASSETS := A_ScriptDir . "\ASSETS"
SFX := ASSETS . "\SFX"
IMG := ASSETS . "\IMG"

; Include Tables

;#Include MODULES\FUNC_BIND.ahk
#Include MODULES\FUNC_SOUND.ahk
#Include MODULES\FUNC_UI.ahk
#Include MODULES\FUNC_GENERAL.ahk

;Config

RebindOn := IniRead(ConfigPath, "Global", "StartOn")
RebindOn := RebindOn = "true"

ToggleState := RebindOn ? "On" : "Off"

;


F3::{
    SELECTION_SHOW()
    PlaySoundAsync(SFX . "\SELECT.mp3", 0.4, 1)
}

F1::{
    global RebindOn
    RebindOn := !RebindOn

    ToggleState := RebindOn ? "On" : "Off"

    RunCheck(ToggleState)

    if RebindOn {
        if OverlayOn {
           OVERLAY_SHOW()
        }
        SoundBeep(500, 200)
    } else {
        if OverlayOn {
           OVERLAY_HIDE()
        }
        SoundBeep(200, 500)
    }
}

;init script

OVERLAY_SHOW()
RebindCheck(Character)
RunCheck(ToggleState)



