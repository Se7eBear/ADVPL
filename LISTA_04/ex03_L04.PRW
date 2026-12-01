#include "totvs.ch"

User Function ex03_L04()
    Local nSalario := 0
    Local nPercentual := 0
    Local nAumento := 0
    Local nNovoSalario := 0
    Local cMsg := ""

    nSalario := Val(FWInputBox("Informe o salario mensal atual", ""))
    nPercentual := Val(FWInputBox("Informe o percentual de reajuste", ""))

    If nSalario <= 0 .Or. nPercentual < 0
        FWAlertWarning("O salario deve ser positivo e o reajuste nao pode ser negativo.", "Atencao")
        Return Nil
    EndIf

    nAumento := nSalario * nPercentual / 100
    nNovoSalario := nSalario + nAumento
    cMsg := "Salario atual: R$ " + Transform(nSalario, "@E 999,999,999.99") + CRLF
    cMsg += "Reajuste: " + cValToChar(nPercentual) + "%" + CRLF
    cMsg += "Valor do aumento: R$ " + Transform(nAumento, "@E 999,999,999.99") + CRLF
    cMsg += "Novo salario: R$ " + Transform(nNovoSalario, "@E 999,999,999.99")

    FWAlertInfo(cMsg, "Reajuste salarial")
Return Nil
