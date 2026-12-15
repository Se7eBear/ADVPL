#include "totvs.ch"

User Function ex14_L05()
    Local aLetras := CarregaMinus()

    FWAlertInfo(ArrToTexto(aLetras, " "), "12 letras minusculas sem repeticao")
Return Nil

Static Function CarregaMinus()
    Local aArr  := {}
    Local cChar := ""

    Do While Len(aArr) < 12
        cChar := Chr(Randomize(97, 123))
        If AScan(aArr, cChar) == 0
            aAdd(aArr, cChar)
        EndIf
    EndDo
Return aArr

