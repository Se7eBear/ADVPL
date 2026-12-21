#include "totvs.ch"

User Function A010TOK()
    Local cPrefixo := "Cad. Manual - "

    FWAlertInfo("PE A010TOK foi chamado", "Teste")

    If INCLUI .OR. ALTERA
        If Left(Alltrim(M->B1_DESC), Len(cPrefixo)) != cPrefixo
            M->B1_DESC := cPrefixo + Alltrim(M->B1_DESC)
        EndIf
    EndIf
Return .T.

//ponto de entrada
