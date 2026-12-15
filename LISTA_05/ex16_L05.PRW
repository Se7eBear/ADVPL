User Function ex16_L05()
    Local aAlunos := Array(4)
    Local cNome   := ""
    Local nNota   := 0
    Local nSoma   := 0
    Local nI      := 0
    Local nJ      := 0
    Local cMsg    := ""

    // Leitura
    For nI := 1 To Len(aAlunos)
        cNome := AllTrim(FWInputBox("Nome do aluno " + cValToChar(nI), Space(30)))
        aAlunos[nI] := {cNome, 0, 0, 0, 0}
        nSoma := 0

        For nJ := 1 To 3
            nNota := Val(FWInputBox("Nota " + cValToChar(nJ) + " de " + cNome, Space(10)))
            aAlunos[nI][nJ + 1] := nNota
            nSoma += nNota
        Next nJ

        aAlunos[nI][5] := nSoma / 3
    Next nI

    // Exibicao
    For nI := 1 To Len(aAlunos)
        cMsg += "Nome: " + aAlunos[nI][1] + CRLF
        cMsg += "Notas: " + cValToChar(aAlunos[nI][2]) + " / " + ;
                            cValToChar(aAlunos[nI][3]) + " / " + ;
                            cValToChar(aAlunos[nI][4]) + CRLF
        cMsg += "Media: " + Transform(aAlunos[nI][5], "@E 999.99") + CRLF + CRLF
    Next nI

    FWAlertInfo(cMsg, "Boletim")
Return Nil
