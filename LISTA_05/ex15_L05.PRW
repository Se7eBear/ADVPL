#include "totvs.ch"

User Function ex15_L05()
    Local aNums := Array(12)
    Local nI := 0
    Local nJ := 0
    Local nAux := 0
    Local lTrocou := .F.

    For nI := 1 To Len(aNums)
        aNums[nI] := Val(FWInputBox("Digite o elemento " + cValToChar(nI) + " do array A", Space(10)))
    Next nI

    For nI := 1 To Len(aNums) - 1
        lTrocou := .F.
        For nJ := 1 To Len(aNums) - nI
            If aNums[nJ] > aNums[nJ + 1]
                nAux := aNums[nJ]
                aNums[nJ] := aNums[nJ + 1]
                aNums[nJ + 1] := nAux
                lTrocou := .T.
            EndIf
        Next nJ

        If !lTrocou
            Exit
        EndIf
    Next nI

    FWAlertInfo(ArrToTexto(aNums), "Ordem crescente")
Return Nil
