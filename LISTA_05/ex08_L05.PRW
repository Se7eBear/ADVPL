#include "totvs.ch"

User Function ex08_L05()
    Local aNums := LerArray(8, "A")
    Local nI := 0
    Local nJ := 0
    Local cAux := ""
    Local cMsg := ""

    For nI := 1 to Len(aNums) / 2
        nJ := len(aNums) - nI + 1
        cAux := aNums[nI]
        aNums[nI] := aNums[nJ]
        aNums[nJ] := cAux
    Next nI

    For nI := 1 to len(aNums)
        cMsg += cValToChar(aNums[nI]) + CRLF
    Next nI

    FWAlertInfo(cMsg, "Array invertido")
Return Nil

Static Function LerArray(nTam, cNome)
    Local aArray := Array(nTam)
    Local nI := 0

    For nI := 1 to nTam
        aArray[nI] := Val(FWInputBox("Digite o elemento " + cValToChar(nI) + " do array " + cNome, space(10)))
    Next nI
Return aArray

// [B][o][m][d][i][a][!][?]
// [?][!][a][i][d][m][o][B]
// nI = 1
// nJ = 8
// aNmus[nI] = ?
// aNums[nJ] = B
// cAux = B
