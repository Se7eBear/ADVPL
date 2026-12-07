#include "totvs.ch"

User Function ex10_L04()

    Local nHourValue := Val(FWInputBox("Informe o valor da hora em reais:"))
    Local nHours     := Val(FWInputBox("Informe a quantidade de horas trabalhadas no mes:"))
    Local nGross     := 0
    Local nIrRate    := 0
    Local nIr        := 0
    Local nInss      := 0
    Local nFgts      := 0
    Local nDiscounts := 0
    Local nNet       := 0
    Local cMessage   := ""

    If nHourValue <= 0 .Or. nHours <= 0
        FWAlertInfo("O valor da hora e a quantidade de horas devem ser maiores que zero.", "Folha de pagamento")
        Return Nil
    EndIf

    nGross := nHourValue * nHours

    If nGross <= 1200
        nIrRate := 0
    ElseIf nGross <= 1800
        nIrRate := 0.05
    ElseIf nGross <= 2500
        nIrRate := 0.10
    Else
        nIrRate := 0.20
    EndIf

    nIr := nGross * nIrRate
    nInss := nGross * 0.10
    nFgts := nGross * 0.11
    nDiscounts := nIr + nInss
    nNet := nGross - nDiscounts

    cMessage := "Salario bruto: R$ " + AllTrim(Str(nGross, 12, 2)) + ;
        Chr(13) + "(-) IR (" + AllTrim(Str(nIrRate * 100, 5, 0)) + ;
        "%): R$ " + AllTrim(Str(nIr, 12, 2)) + ;
        Chr(13) + "(-) INSS (10%): R$ " + AllTrim(Str(nInss, 12, 2)) + ;
        Chr(13) + "FGTS (11%): R$ " + AllTrim(Str(nFgts, 12, 2)) + ;
        Chr(13) + "Total de descontos: R$ " + AllTrim(Str(nDiscounts, 12, 2)) + ;
        Chr(13) + "Salario liquido: R$ " + AllTrim(Str(nNet, 12, 2))

    FWAlertInfo(cMessage, "Folha de pagamento")

Return Nil
