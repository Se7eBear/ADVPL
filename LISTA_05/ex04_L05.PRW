#include "totvs.ch"

User Function ex04_L05()
    Local aNums := Array(10)
    Local nI := 0
    Local cMsg := ""

    For nI := 1 to Len(aNums)
        aNums[nI] := nI * 2
        cMsg += cValToChar(aNums[nI]) + CRLF
    Next nI

    FWAlertInfo(cMsg, "Array de pares")
Return Nil
