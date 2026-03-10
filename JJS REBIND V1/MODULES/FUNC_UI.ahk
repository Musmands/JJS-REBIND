#Requires AutoHotkey v2.0

#Include FUNC_BIND.ahk
#Include FUNC_SOUND.ahk
#Include FUNC_GENERAL.ahk

global IMG, SFX, ASSETS, ConfigPath

;Config

BindedCharacters := ["Default", "Choso", "Todo", "Yuki", "Yuji", "Naoya", "Mahito", "Charles"]

ImageSize := ToNumber(IniRead(ConfigPath, "Overlay", "OverlaySize", 150))
OverlayOn := IniRead(ConfigPath, "Overlay", "OverlayOn", 1)

OverlayOn := OverlayOn = "true"

; INIT_UI

Ui := Gui()
DropDown := Ui.Add("ComboBox", "vChoice w200", BindedCharacters)
DropDown.OnEvent("Change", (*) => PlaySoundAsync(SFX . "\SELECT2.mp3", 0.3 , (Random(95,105)/100)))
Ui.Add("Button", "w100", "Submit").OnEvent("Click", (*) => SUBMITRESULT(Ui))

for i, v in BindedCharacters {
    if v = Character {
        DropDown.Value := i
        break
    }
}

; Character Overlay

Overlay := Gui("+AlwaysOnTop -Caption +ToolWindow")
Overlay.BackColor := "800080"
WinSetTransColor("800080", Overlay)
Picture := Overlay.Add("Picture", "x0 y0 w" . ImageSize . " h" . ImageSize, IMG . "\Default.Png")

; Create invisible owner window
Owner := Gui("+ToolWindow -Caption")  ; hidden dummy window
hOwner := Owner.Hwnd

; Set the owner to hide from Alt+Tab
DllCall("SetWindowLongPtr", "Ptr", Overlay.Hwnd, "Int", -8, "Ptr", hOwner)





; Funcs >> Out 
SELECTION_SHOW(){
    Ui.Show()
}
SELECTION_HIDE(){
    Ui.Hide()
}
SUBMITRESULT(GUI){
    global Character, SFX
    Character := GUI.Submit().Choice

    IniWrite(" " . Character, ConfigPath, "Global", "CurrentCharacter")

    RebindCheck(Character)
    RunCheck(ToggleState)

    PlaySoundAsync(SFX . "\CONFIRM.mp3", 0.7, 1)
}

; Overlay Stuff
OVERLAY_SHOW(){
    if OverlayOn = false {
        return
    }
    Overlay.Show("x0 y" . A_ScreenHeight-ImageSize . " AutoSize NA NoActivate")
}
OVERLAY_HIDE(){
    if OverlayOn = false {
        return
    }
    Overlay.Hide()
}
OVERLAY_NEW(New_IMG){
    if OverlayOn = false {
        return
    }
    Picture.Value := New_IMG
    Picture.Redraw()
}