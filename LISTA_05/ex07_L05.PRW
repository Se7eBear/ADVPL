#include "totvs.ch"

User Function ex07_L05()
    Local aNumsA := LerArray(15, "A")
    Local aNumsB := Array(15)
    Local nI := 0
    Local nJ := 0
    Local cMsg := ""

    for nI := len(aNumsA) To 1 Step -1
        nJ++
        aNumsB[nJ] := aNumsA[nI]
        cMsg := cValToChar(aNumsB[nJ]) + CRLF
    Next nI

    FWAlertInfo(cMsg, "Array B carregado")

Return Nil

Static Function LerArray(nTam, cNome)
    Local aArray := Array(nTam)
    Local nI := 0

    For nI := 1 to nTam
        aArray[nI] := Val(FWInputBox("Digite o elemento " + cValToChar(nI) + " do array " + cNome, space(10)))
    Next nI
Return aArray
