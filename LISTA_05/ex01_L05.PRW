#include "totvs.ch"

User Function ex01_L05()
    Local aDias := {"Domingo", "Segunda", "Terca", "Quarta", "Quinta", "Sexta", "Sabado"}
    Local nNum := 0

    nNum := Val(FWInputBox("Digite um numero de 1 a 7", Space(2)))
    If nNum != Int(nNum) .OR. nNum < 1 .OR. nNum > 7
        FWAlertWarning("Valor nao aceito.")
    else
        FWAlertInfo(cValToChar(nNum) + " - " + aDias[nNum], "Dias da Semana")
    EndIf
Return Nil
