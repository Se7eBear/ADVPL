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
