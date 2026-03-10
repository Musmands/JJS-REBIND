#Requires AutoHotkey v2.0

; Paths

; Get DLL
DllCall("LoadLibrary", "Str", A_ScriptDir . "\Sound Player.dll")

; 
PlaySoundAsync(Path, Volume := 1.0, Pitch := 1.0) {
    ret := DllCall(A_ScriptDir . "\Sound Player.dll\PlaySoundC"
        , "WStr", Path
        , "Float", Volume
        , "Float", Pitch
        , "Int")
    return ret
}

