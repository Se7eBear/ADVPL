#include "totvs.ch"

User Function ex13_L05()
    Local aLetras := popule()
    FWAlertInfo(aLetras, "Array aleatorio")
Return Nil

Static Function popule()
    Local aLetras := {}
    Local nI := 0

    For nI := 1 To Len(aLetras)
        aLetras[nI] := Chr(Randomize(65, 91))
    Next nI
Return aLetras
