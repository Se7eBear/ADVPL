#include "totvs.ch"

User Function ex14_L04()

    Local cProduct := AllTrim(FWInputBox("Selecione um produto informando seu código:"))
    Local cAlias   := GetNextAlias()
    Local cOrder   := ""
    Local cMessage := ""
    Local aOrders  := {}
    Local nPos     := 0

    If Empty(cProduct)
        FWAlertInfo("Informe o código de um produto.", "Consulta de pedidos")
        Return Nil
    EndIf

    DbUseArea(.T., "TOPCONN", RetSqlName("SB1"), cAlias, .F., .T.)
    DbSelectArea(cAlias)
    DbSetOrder(1)

    If !DbSeek(xFilial("SB1") + cProduct)
        DbCloseArea()
        FWAlertInfo("O código informado não existe no cadastro de produtos.", "Produto não encontrado")
        Return Nil
    EndIf
    DbCloseArea()

    cAlias := GetNextAlias()
    DbUseArea(.T., "TOPCONN", RetSqlName("SC6"), cAlias, .F., .T.)
    DbSelectArea(cAlias)
    DbGoTop()

    While !(cAlias)->(Eof())
        If (cAlias)->C6_FILIAL == xFilial("SC6") .And. ;
           AllTrim((cAlias)->C6_PRODUTO) == cProduct
            cOrder := AllTrim((cAlias)->C6_NUM)
            If AScan(aOrders, {|cItem| cItem == cOrder}) == 0
                AAdd(aOrders, cOrder)
            EndIf
        EndIf
        DbSkip()
    EndDo

    DbCloseArea()

    If Len(aOrders) == 0
        cMessage := "O produto não está sendo usado em pedidos de venda."
    Else
        For nPos := 1 To Len(aOrders)
            cMessage += "Pedido de venda: " + aOrders[nPos] + Chr(13)
        Next nPos
    EndIf

    FWAlertInfo(cMessage, "Pedidos de venda do produto")

Return Nil
