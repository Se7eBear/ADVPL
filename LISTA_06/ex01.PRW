#Include "TOTVS.ch"

User Function MT010INC()
    FWAlertInfo("MT010INC chamado", "Teste")
    AddPrefixo()
Return Nil

User Function MT010ALT()
    FWAlertInfo("MT010ALT chamado", "Teste")
    AddPrefixo()
Return Nil

Static Function AddPrefixo()
    Local cPrefixo := "Cad. Manual - "

    If Left(SB1->B1_DESC, Len(cPrefixo)) != cPrefixo
        RecLock("SB1", .F.)
        SB1->B1_DESC := cPrefixo + AllTrim(SB1->B1_DESC)
        SB1->(MsUnlock())
    EndIf
Return Nil
