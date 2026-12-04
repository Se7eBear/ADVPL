#include "totvs.ch"

User Function ex11_L04()

    Local cProduct := AllTrim(FWInputBox("Informe o código do produto:"))
    Local cAlias   := GetNextAlias()
    Local cMessage := ""

    If Empty(cProduct)
        FWAlertInfo("Informe um código de produto.", "Consulta de produto")
        Return Nil
    EndIf

    DbUseArea(.T., "TOPCONN", RetSqlName("SB1"), cAlias, .F., .T.)
    DbSelectArea(cAlias)
    DbSetOrder(1)

    If DbSeek(xFilial("SB1") + cProduct)
        cMessage := "Código: " + AllTrim((cAlias)->B1_COD) + ;
            Chr(13) + "Descrição: " + AllTrim((cAlias)->B1_DESC) + ;
            Chr(13) + "Preço de venda: R$ " + AllTrim(Str((cAlias)->B1_PRV1, 12, 2))
        FWAlertInfo(cMessage, "Produto encontrado")
    Else
        FWAlertInfo("O código informado não existe no cadastro de produtos.", "Produto não encontrado")
    EndIf

    DbCloseArea()

Return Nil
