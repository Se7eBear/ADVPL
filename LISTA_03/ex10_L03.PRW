#include "totvs.ch"

User Function ex10_L03(cCod)
    Local cAliasP := GetNextAlias()
    Local cAliasM := GetNextAlias()
    Local cMsg    := ""

    If Select("SX2") == 0
        RpcSetEnv("99", "01")
    EndIf

    If ValType(cCod) != "C" .Or. Empty(cCod)
        cCod := FWInputBox("Informe o codigo do produto", "")
    EndIf
    cCod := AllTrim(cCod)

    If Empty(cCod)
        FWAlertWarning("Informe um codigo.", "Atencao")
        Return Nil
    EndIf

    BeginSql Alias cAliasP
        SELECT B1_COD, B1_DESC
          FROM %table:SB1% SB1
         WHERE B1_FILIAL = %xFilial:SB1%
           AND SB1.%NotDel%
           AND B1_COD    = %exp:cCod%
    EndSql

    If (cAliasP)->(Eof())
        (cAliasP)->(DbCloseArea())
        FWAlertWarning("O produto " + cCod + " nao existe.", "Atencao")
        Return Nil
    EndIf
    cMsg := AllTrim((cAliasP)->B1_DESC)
    (cAliasP)->(DbCloseArea())

    BeginSql Alias cAliasM
        SELECT AVG(TOTAL_PED) AS MEDIA, COUNT(*) AS QTD
          FROM (
                SELECT C6_NUM, SUM(C6_QTDVEN) AS TOTAL_PED
                  FROM %table:SC6% SC6
                 WHERE C6_FILIAL  = %xFilial:SC6%
                   AND SC6.%NotDel%
                   AND C6_PRODUTO = %exp:cCod%
                 GROUP BY C6_NUM
               ) T
    EndSql

    If (cAliasM)->QTD == 0
        FWAlertWarning("O produto " + cMsg + " nao esta em nenhum pedido de venda.", "Atencao")
    Else
        FWAlertInfo("Produto: " + cMsg + CRLF + ;
                "Media de quantidade: " + cValToChar(Round((cAliasM)->MEDIA, 2)), "Media")
    EndIf
    (cAliasM)->(DbCloseArea())
Return Nil
