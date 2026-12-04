#include "totvs.ch"

User Function ex04_L04()

    Local nAltura := Val(FWInputBox("Valor da altura em metros"))
    Local nLargura := Val(FWInputBox("Valor da largura em metros"))
    Local nArea := nAltura * nLargura
    Local nTinta := nArea / 2

    FWAlertInfo("Area calculada: " + cValToChar(nArea) + "m2" + CRLF + "Quantidade de tinta necessaria: " + cValToChar(nTinta) + " litros", "Quantidade de tinta")

Return Nil
