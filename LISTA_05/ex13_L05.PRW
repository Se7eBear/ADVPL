#include "totvs.ch"

User Function ex13_L05()
    Local aLetras := Array(50)
    Local nI := 0

    For nI := 1 To Len(aLetras)
        aLetras[nI] := Chr(Randomize(65, 91))
    Next nI

    FWAlertInfo(ArrToTexto(aLetras, " "), "50 letras maiusculas")
Return Nil
