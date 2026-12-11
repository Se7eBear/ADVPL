#include "totvs.ch"

User Function ex03_L05()
    Local aNums := Array(30)
    Local nI := 0
    Local cMsg := ""

    For nI := 1 to Len(aNums)
        aNums[nI] := nI
        cMsg += cValToChar(aNums[nI]) + CRLF
    Next nI

    FWAlertInfo(cMsg, "Array populado")

Return Nil
