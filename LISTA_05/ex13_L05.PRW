User Function ex13_L05()
    Local aLetras := CarregaMaius()

    FWAlertInfo(ArrToTexto(aLetras, " "), "50 letras maiusculas")
Return Nil

Static Function CarregaMaius()
    Local aArr := Array(50)
    Local nI   := 0

    For nI := 1 To Len(aArr)
        aArr[nI] := Chr(Randomize(65, 91))   // 65 = "A" ... 90 = "Z"
    Next nI
Return aArr
