#include "totvs.ch"

User Function ex09_L05()
    Local aNumsA := LerArray(8, "A")
    Local aNumsB := Array(8)
    Local nI := 0
    Local cMsg := ""

    For nI := 1 to len(aNumsA)
        aNumsB[nI] := aNumsB[nI] * 3
        cMsg += cValToChar(aNumsB[nI]) + CRLF
    Next nI

    FWAlertInfo(cMsg, "Array B carregado com o Triplo de A")
Return Nil

Static Function LerArray(nTam, cNome)
    Local aArray := Array(nTam)
    Local nI := 0

    For nI := 1 to nTam
        aArray[nI] := Val(FWInputBox("Digite o elemento " + cValToChar(nI) + " do array " + cNome, space(10)))
    Next nI
Return aArray
