#include "totvs.ch"

User Function ex12_L04()
    Local cDtIni := AllTrim(FWInputBox("Data inicial (AAAAMMDD):"))
    Local cDtFim := AllTrim(FWInputBox("Data final (AAAAMMDD):"))
    Local cAlias := GetNextAlias()
    Local cMsg   := ""

    If Empty(StoD(cDtIni)) .Or. Empty(StoD(cDtFim)) .Or. cDtIni > cDtFim
        FWAlertInfo("Informe datas validas (AAAAMMDD) e um periodo correto.", "Pedidos de compra")
        Return Nil
    EndIf

    BeginSQL Alias cAlias
        SELECT DISTINCT C7_NUM
        FROM %table:SC7% SC7
        WHERE C7_FILIAL = %xFilial:SC7%
          AND C7_EMISSAO BETWEEN %exp:cDtIni% AND %exp:cDtFim%
          AND SC7.%notDel%
        ORDER BY C7_NUM
    EndSQL

    While !(cAlias)->(Eof())
        cMsg += "Pedido: " + AllTrim((cAlias)->C7_NUM) + CRLF
        (cAlias)->(DbSkip())
    EndDo
    (cAlias)->(DbCloseArea())

    FWAlertInfo(IIf(Empty(cMsg), "Nenhum pedido no periodo informado.", cMsg), "Pedidos de compra")
Return Nil
