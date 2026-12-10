#include "totvs.ch"

User Function ex11_L04()
    Local cProduct := PadR(AllTrim(FWInputBox("Informe o codigo do produto:")), TamSX3("B1_COD")[1])
    Local cAlias   := GetNextAlias()

    If Empty(cProduct)
        FWAlertInfo("Informe um codigo de produto.", "Consulta de produto")
        Return Nil
    EndIf

    BeginSQL Alias cAlias
        SELECT B1_COD, B1_DESC, B1_PRV1
        FROM %table:SB1% SB1
        WHERE B1_FILIAL = %xFilial:SB1%
          AND B1_COD = %exp:cProduct%
          AND SB1.%notDel%
    EndSQL

    If (cAlias)->(Eof())
        FWAlertInfo("O codigo informado nao existe no cadastro de produtos.", "Produto nao encontrado")
    Else
        FWAlertInfo("Codigo: " + AllTrim((cAlias)->B1_COD) + CRLF + ;
                    "Descricao: " + AllTrim((cAlias)->B1_DESC) + CRLF + ;
                    "Preco de venda: R$ " + AllTrim(Str((cAlias)->B1_PRV1, 12, 2)), "Produto encontrado")
    EndIf
    (cAlias)->(DbCloseArea())
Return Nil
