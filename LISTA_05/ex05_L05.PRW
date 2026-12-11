#include "totvs.ch"

User Function ex05_L05()
    Local aNumsA := LerArray(20, "A")
    Local aNumsB := LerArray(20, "B")
    Local aNumsC := Array(20)
    Local nI := 0
    Local cMsg := ""

    For nI := 1 to Len(aNumsA)
        aNumsC[nI] := aNumsA[nI] + aNumsB[nI]
        cMsg += cValToChar(aNumsC[nI]) + CRLF
    Next nI

    FWAlertInfo(cMsg, "Array C carregado")

Return Nil

Static Function LerArray(nTam, cNome)
    Local aArray := Array(nTam)
    Local nI := 0

    For nI := 1 to nTam
        aArray[nI] := Val(FWInputBox("Digite o elemento " + cValToChar(nI) + " do array " + cNome, space(10)))
    Next nI
Return aArray
