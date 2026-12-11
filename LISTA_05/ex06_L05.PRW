#include "totvs.ch"

User Function ex06_L05()
    Local aNumsA := LerArray(10, "A")
    Local aNumsB := LerArray(10, "B")
    Local aNumsC := Array(20)
    Local cMsg := ""
    Local nI := 0

    For nI := 1 to len(aNumsC)
        If nI % 2 == 1
            aNumsC[nI] := aNumsA[(nI + 1) / 2]
            cMsg += cValToChar(aNumsC[nI]) + CRLF
        Else
            aNumsC[nI] := aNumsB[nI / 2]
            cMsg += cValToChar(aNumsC[nI]) + CRLF
        EndIf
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
