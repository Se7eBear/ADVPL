#Include "TOTVS.ch"

// Ex. 1 e 5 - Cadastro de produtos (MATA010)
User Function A010TOK()
    Local cPrefixo  := "Cad. Manual - "
    Local cNovaDesc := ""

    If INCLUI .Or. ALTERA
        If Left(M->B1_DESC, Len(cPrefixo)) != cPrefixo
            cNovaDesc := Left(cPrefixo + AllTrim(M->B1_DESC), TamSX3("B1_DESC")[1])
            FWFldPut("B1_DESC", cNovaDesc)
        EndIf
    EndIf

    If INCLUI
        FWFldPut("B1_MSBLQL", "1")
    EndIf
Return .T.

// Ex. 2 - Impede exclusao de pedido com Tipo de Inclusao = Automatico (MATA410)
User Function A410EXC()
    Local lRet := .T.

    If SC5->C5_XTPINC == "2"
        FWAlertWarning("Pedidos com Tipo de Inclusao 'Automatico' nao podem ser excluidos.", "Exclusao bloqueada")
        lRet := .F.
    EndIf
Return lRet

// Ex. 3 - Cores do browse de Pedidos de Venda
User Function MA410COR()
    Local aCores := PARAMIXB
    Local nI     := 0

    For nI := 1 To Len(aCores)
        If aCores[nI][2] == "ENABLE"
            aCores[nI][2] := "CHECKOK"
        ElseIf aCores[nI][2] == "DISABLE"
            aCores[nI][2] := "BR_CANCEL"
        ElseIf aCores[nI][2] == "BR_AMARELO"
            aCores[nI][2] := "GCTPIMSE"
        EndIf
    Next nI
Return aCores

// Ex. 4 - Janela de legenda de Pedidos de Venda
User Function MA410LEG()
    Local aLeg := PARAMIXB
    Local nI   := 0

    For nI := 1 To Len(aLeg)
        If aLeg[nI][1] == "ENABLE"
            aLeg[nI][1] := "CHECKOK"
        ElseIf aLeg[nI][1] == "DISABLE"
            aLeg[nI][1] := "BR_CANCEL"
        ElseIf aLeg[nI][1] == "BR_AMARELO"
            aLeg[nI][1] := "GCTPIMSE"
        EndIf
    Next nI
Return aLeg
