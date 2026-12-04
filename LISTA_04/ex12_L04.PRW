#include "totvs.ch"

User Function ex12_L04()

    Local cStartDate := AllTrim(FWInputBox("Data inicial (AAAAMMDD):"))
    Local cEndDate   := AllTrim(FWInputBox("Data final (AAAAMMDD):"))
    Local cAliasPO   := GetNextAlias()
    Local cAliasVend := GetNextAlias()
    Local cOrderKey  := ""
    Local cVendorKey := ""
    Local cVendor    := ""
    Local cVendorName := ""
    Local cMessage   := ""
    Local aOrders    := {}
    Local nPos       := 0

    If Len(cStartDate) != 8 .Or. Len(cEndDate) != 8 .Or. ;
       !IsDigit(SubStr(cStartDate, 1, 8)) .Or. ;
       !IsDigit(SubStr(cEndDate, 1, 8)) .Or. cStartDate > cEndDate
        FWAlertInfo("Informe datas válidas no formato AAAAMMDD e um período correto.", "Consulta de pedidos")
        Return Nil
    EndIf

    DbUseArea(.T., "TOPCONN", RetSqlName("SC7"), cAliasPO, .F., .T.)
    DbUseArea(.T., "TOPCONN", RetSqlName("SA2"), cAliasVend, .F., .T.)

    DbSelectArea(cAliasPO)
    DbGoTop()

    While !(cAliasPO)->(Eof())
        If (cAliasPO)->C7_FILIAL == xFilial("SC7") .And. ;
           (cAliasPO)->C7_EMISSAO >= cStartDate .And. ;
           (cAliasPO)->C7_EMISSAO <= cEndDate

            cOrderKey := AllTrim((cAliasPO)->C7_NUM)
            cVendorKey := AllTrim((cAliasPO)->C7_FORNECE)
            cVendor := cVendorKey + AllTrim((cAliasPO)->C7_LOJA)

            If AScan(aOrders, {|aOrder| aOrder[1] == cOrderKey .And. aOrder[2] == cVendor}) == 0
                cVendorName := "Fornecedor não localizado"

                DbSelectArea(cAliasVend)
                DbSetOrder(1)
                If DbSeek(xFilial("SA2") + cVendorKey + AllTrim((cAliasPO)->C7_LOJA))
                    cVendorName := AllTrim((cAliasVend)->A2_NOME)
                EndIf

                AAdd(aOrders, {cOrderKey, cVendor, cVendorName})
            EndIf
        EndIf

        DbSelectArea(cAliasPO)
        DbSkip()
    EndDo

    If Len(aOrders) == 0
        cMessage := "Não foram encontrados pedidos de compra no período informado."
    Else
        For nPos := 1 To Len(aOrders)
            cMessage += "Pedido: " + aOrders[nPos][1] + ;
                " - Fornecedor: " + aOrders[nPos][3] + Chr(13)
        Next nPos
    EndIf

    DbSelectArea(cAliasPO)
    DbCloseArea()
    DbSelectArea(cAliasVend)
    DbCloseArea()

    FWAlertInfo(cMessage, "Pedidos de compra")

Return Nil
