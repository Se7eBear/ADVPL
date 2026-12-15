#include "totvs.ch"

User Function ex16_L04()

    Local cState   := Upper(AllTrim(FWInputBox("Informe a sigla do estado (UF):")))
    Local cAlias   := GetNextAlias()
    Local cMessage := ""

    If Len(cState) != 2
        FWAlertInfo("Informe a sigla do estado com duas letras.", "Consulta de clientes")
        Return Nil
    EndIf

    BeginSQL Alias cAlias
        SELECT A1_COD, A1_LOJA, A1_NOME
        FROM %table:SA1% SA1
        WHERE A1_FILIAL = %xFilial:SA1%
          AND A1_EST = %exp:cState%
          AND SA1.%notDel%
        ORDER BY A1_NOME
    EndSQL

    While !(cAlias)->(Eof())
        cMessage += AllTrim((cAlias)->A1_COD) + "/" + ;
            AllTrim((cAlias)->A1_LOJA) + " - " + ;
            AllTrim((cAlias)->A1_NOME) + CRLF
        (cAlias)->(DbSkip())
    EndDo

    (cAlias)->(DbCloseArea())

    If Empty(cMessage)
        cMessage := "Nao foram encontrados clientes para o estado informado."
    EndIf

    FWAlertInfo(cMessage, "Clientes do estado " + cState)

Return Nil
