#include "totvs.ch"

User Function ex14_L04()

    Local cProduct := AllTrim(FWInputBox("Selecione um produto informando seu codigo:"))
    Local cAlias   := GetNextAlias()
    Local cMessage := ""

    If Empty(cProduct)
        FWAlertInfo("Informe o codigo de um produto.", "Consulta de pedidos")
        Return Nil
    EndIf

    BeginSQL Alias cAlias
        SELECT B1_COD
        FROM %table:SB1% SB1
        WHERE B1_FILIAL = %xFilial:SB1%
          AND B1_COD = %exp:cProduct%
          AND SB1.%notDel%
    EndSQL

    If (cAlias)->(Eof())
        (cAlias)->(DbCloseArea())
        FWAlertInfo("O codigo informado nao existe no cadastro de produtos.", "Produto nao encontrado")
        Return Nil
    EndIf
    (cAlias)->(DbCloseArea())

    cAlias := GetNextAlias()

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
