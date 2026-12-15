User Function ex15_L05()
    Local aNums := LerArray(12, "A")

    Ordena(aNums)

    FWAlertInfo(ArrToTexto(aNums), "Ordem crescente")
Return Nil

Static Function Ordena(aArr)
    Local nI     := 0
    Local nJ     := 0
    Local nAux   := 0
    Local lTrocou := .F.

    For nI := 1 To Len(aArr) - 1
        lTrocou := .F.
        // a cada volta o maior "sobe" para o fim, entao o limite diminui
        For nJ := 1 To Len(aArr) - nI
            If aArr[nJ] > aArr[nJ + 1]
                nAux        := aArr[nJ]
                aArr[nJ]    := aArr[nJ + 1]
                aArr[nJ + 1] := nAux
                lTrocou := .T.
            EndIf
        Next nJ

        If !lTrocou      // nenhuma troca = ja esta ordenado
            Exit
        EndIf
    Next nI
Return Nil
