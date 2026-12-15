#include "totvs.ch"

User Function ex10_L05()
    Local aNumsA := LerArray(10, "A")
    Local aNumsB := LerArray(15, "B")
    Local aNumsC := Array(Len(aNumsA) + Len(aNumsB))
    Local nI     := 0
    Local cMsg   := ""

    For nI := 1 To Len(aNumsA)
        aNumsC[nI] := aNumsA[nI]
    Next nI

    For nI := 1 To Len(aNumsB)
        aNumsC[Len(aNumsA) + nI] := aNumsB[nI]
    Next nI

    For nI := 1 To Len(aNumsC)
        cMsg += cValToChar(aNumsC[nI]) + CRLF
    Next nI

    FWAlertInfo(cMsg, "Array C (A + B)")
Return Nil

Static Function LerArray(nTam, cNome)
    Local aArray := Array(nTam)
    Local nI     := 0

    For nI := 1 To nTam
        aArray[nI] := Val(FWInputBox("Digite o elemento " + cValToChar(nI) + " do array " + cNome, Space(10)))
    Next nI
Return aArray
