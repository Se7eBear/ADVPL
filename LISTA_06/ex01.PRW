#Include "TOTVS.ch"

User Function A010TOK()
    Local cPrefixo := "Cad. Manual - "
    Local cDescricao := AllTrim(M->B1_DESC)

    If Left(cDescricao, Len(cPrefixo)) != cPrefixo
        M->B1_DESC := cPrefixo + cDescricao
    EndIf

    FWAlertInfo("Descrição no PE: " + AllTrim(M->B1_DESC), "Teste")

Return .T.
