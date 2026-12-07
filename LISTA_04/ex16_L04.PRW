#include "totvs.ch"

User Function ex16_L04()

    Local cState   := Upper(AllTrim(FWInputBox("Informe a sigla do estado (UF):")))
    Local cAlias   := GetNextAlias()
    Local cMessage := ""
    Local nClients := 0

    If Len(cState) != 2
        FWAlertInfo("Informe a sigla do estado com duas letras.", "Consulta de clientes")
        Return Nil
    EndIf

    DbUseArea(.T., "TOPCONN", RetSqlName("SA1"), cAlias, .F., .T.)
    DbSelectArea(cAlias)
    DbGoTop()

    While !(cAlias)->(Eof())
        If (cAlias)->A1_FILIAL == xFilial("SA1") .And. ;
           Upper(AllTrim((cAlias)->A1_EST)) == cState
            cMessage += AllTrim((cAlias)->A1_COD) + "/" + ;
                AllTrim((cAlias)->A1_LOJA) + " - " + ;
                AllTrim((cAlias)->A1_NOME) + Chr(13)
            nClients++
        EndIf
        DbSkip()
    EndDo

    DbCloseArea()

    If nClients == 0
        cMessage := "Nao foram encontrados clientes para o estado informado."
    EndIf

    FWAlertInfo(cMessage, "Clientes do estado " + cState)

Return Nil
