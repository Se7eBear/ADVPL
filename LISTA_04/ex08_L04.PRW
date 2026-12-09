#include "totvs.ch"

User Function ex08_L04()

    Local cWeight := FWInputBox("Informe seu peso em kg:")
    Local cHeight := FWInputBox("Informe sua altura em metros:")
    Local nWeight := Val(cWeight)
    Local nHeight := Val(cHeight)
    Local nImc    := 0
    Local cClass  := ""
    Local cGrauObesidade := ""

    If nWeight <= 0 .Or. nHeight <= 0
        FWAlertInfo("Peso e altura devem ser maiores que zero.", "Calculo do IMC")
        Return Nil
    EndIf

    nImc := nWeight / (nHeight * nHeight)

    If nImc < 18.5
        cClass := "Magreza"
        cGrauObesidade := "0"
    ElseIf nImc < 25
        cClass := "Normal"
        cGrauObesidade := "0"
    ElseIf nImc < 30
        cClass := "Sobrepeso"
        cGrauObesidade := "I"
    ElseIf nImc < 40
        cClass := "Obesidade"
        cGrauObesidade := "II"
    Else
        cClass := "Obesidade grave"
        cGrauObesidade := "III"
    EndIf

    FWAlertInfo("IMC: " + AllTrim(Str(nImc, 10, 2)) + ;
        CRLF + "Classificacao: " + cClass + ;
        CRLF + "Obesidade (grau): " + cGrauObesidade, "Resultado do IMC")

Return Nil
