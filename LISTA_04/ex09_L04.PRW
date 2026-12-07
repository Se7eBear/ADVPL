#include "totvs.ch"

User Function ex09_L04()

    Local cGender := Upper(AllTrim(FWInputBox("Informe o sexo (H/M):")))
    Local cWeight := FWInputBox("Informe seu peso em kg:")
    Local cHeight := FWInputBox("Informe sua altura em cm:")
    Local cAge    := FWInputBox("Informe sua idade:")
    Local nWeight := Val(cWeight)
    Local nHeight := Val(cHeight)
    Local nAge    := Val(cAge)
    Local nTmb    := 0

    If cGender != "H" .And. cGender != "M"
        FWAlertInfo("Informe H para homem ou M para mulher.", "Calculo da TMB")
        Return Nil
    EndIf

    If nWeight <= 0 .Or. nHeight <= 0 .Or. nAge <= 0
        FWAlertInfo("Peso, altura e idade devem ser maiores que zero.", "Calculo da TMB")
        Return Nil
    EndIf

    If cGender == "H"
        nTmb := 66.5 + (13.75 * nWeight) + (5.003 * nHeight) - (6.75 * nAge)
    Else
        nTmb := 655.1 + (9.563 * nWeight) + (1.850 * nHeight) - (4.676 * nAge)
    EndIf

    FWAlertInfo("TMB: " + AllTrim(Str(nTmb, 10, 2)) + " calorias por dia.", "Resultado da TMB")

Return Nil
