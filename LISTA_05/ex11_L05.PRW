#include "totvs.ch"

User Function ex11_L05()
    Local aNumsA := LerArray(10, "A")
    Local aNumsB := Array(Len(aNumsA))
    Local nSoma  := 0
    Local nI     := 0
    Local cMsg   := ""

    For nI := 1 To Len(aNumsA)
        nSoma += aNumsA[nI]          // acumula os valores de A
        aNumsB[nI] := nSoma          // B recebe o total ate esta posicao
        cMsg += cValToChar(aNumsB[nI]) + CRLF
    Next nI

    FWAlertInfo(cMsg, "Array B (soma acumulada de A)")
Return Nil

Static Function LerArray(nTam, cNome)
    Local aArray := Array(nTam)
    Local nI     := 0

    For nI := 1 To nTam
        aArray[nI] := Val(FWInputBox("Digite o elemento " + cValToChar(nI) + " do array " + cNome, Space(10)))
    Next nI
Return aArray
