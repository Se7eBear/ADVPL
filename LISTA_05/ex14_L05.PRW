User Function ex14_L05()
    Local aLetras := CarregaMinus()

    ExibeMinus(aLetras)
Return Nil

Static Function CarregaMinus()
    Local aArr  := {}
    Local cChar := ""

    Do While Len(aArr) < 12
        cChar := Chr(Randomize(97, 123))     // 97 = "a" ... 122 = "z"
        If AScan(aArr, cChar) == 0           // so entra se ainda nao existe
            aAdd(aArr, cChar)
        EndIf
    EndDo
Return aArr

Static Function ExibeMinus(aArr)
    FWAlertInfo(ArrToTexto(aArr, " "), "12 letras minusculas sem repeticao")
Return Nil
