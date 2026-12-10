#include "totvs.ch"

User Function ex13_L04()

    Local cProduct := AllTrim(FWInputBox("Informe o codigo do produto:"))
    Local cAlias   := GetNextAlias()
    Local cMessage := ""

    If Empty(cProduct)
        FWAlertInfo("Informe um codigo de produto.", "Consulta de pedidos")
        Return Nil
    EndIf

    BeginSQL Alias cAlias
        SELECT DISTINCT C6_NUM
        FROM %table:SC6% SC6
        WHERE C6_FILIAL = %xFilial:SC6%
          AND C6_PRODUTO = %exp:cProduct%
          AND SC6.%notDel%
        ORDER BY C6_NUM
    EndSQL

    While !(cAlias)->(Eof())
        cMessage += "Pedido de venda: " + AllTrim((cAlias)->C6_NUM) + CRLF
        (cAlias)->(DbSkip())
    EndDo

    (cAlias)->(DbCloseArea())

    If Empty(cMessage)
        cMessage := "O produto nao esta sendo usado em pedidos de venda."
    EndIf

    FWAlertInfo(cMessage, "Pedidos de venda do produto")

Return Nil
