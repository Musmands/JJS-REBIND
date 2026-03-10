#Requires AutoHotkey v2.0

; Inputs

HoldKey(Duration, Key) {
    d1 := Duration

    SendInput "{" Key " down}"
    Sleep d1
    SendInput "{" Key " up}"
}

; Conversions

ToNumber(Input) {
    return Input + 0
}

ToString(Input){
    return "" . Input
}

; Debugging

GetDebugRunTime(Function, KeyPressed){

    Function()

}