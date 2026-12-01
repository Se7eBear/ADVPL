#include "totvs.ch"

User Function ex01_L04()
    Local nNum1 := 0
    Local nNum2 := 0
    Local cMsg := ""

    nNum1 := Val(FWInputBox("Informe o primeiro numero positivo", ""))
    nNum2 := Val(FWInputBox("Informe o segundo numero positivo", ""))

    If nNum1 <= 0 .Or. nNum2 <= 0
        FWAlertWarning("Os dois numeros devem ser positivos.", "Atencao")
        Return Nil
    EndIf

    cMsg := "Soma: " + cValToChar(nNum1 + nNum2) + CRLF
    cMsg += "Diferenca: " + cValToChar(nNum1 - nNum2) + CRLF
    cMsg += "Produto: " + cValToChar(nNum1 * nNum2) + CRLF
    cMsg += "Quociente: " + cValToChar(nNum1 / nNum2)

    FWAlertInfo(cMsg, "Operacoes")
Return Nil
