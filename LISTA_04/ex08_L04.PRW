#include "totvs.ch"

User Function ex08_L04()

    Local cWeight := FWInputBox("Informe seu peso em kg:")
    Local cHeight := FWInputBox("Informe sua altura em metros:")
    Local nWeight := Val(cWeight)
    Local nHeight := Val(cHeight)
    Local nImc    := 0
    Local cClass  := ""
    Local cDegree := ""

    If nWeight <= 0 .Or. nHeight <= 0
        FWAlertInfo("Peso e altura devem ser maiores que zero.", "Calculo do IMC")
        Return Nil
    EndIf

    nImc := nWeight / (nHeight * nHeight)

    If nImc < 18.5
        cClass := "Magreza"
        cDegree := "0"
    ElseIf nImc < 25
        cClass := "Normal"
        cDegree := "0"
    ElseIf nImc < 30
        cClass := "Sobrepeso"
        cDegree := "I"
    ElseIf nImc < 40
        cClass := "Obesidade"
        cDegree := "II"
    Else
        cClass := "Obesidade grave"
        cDegree := "III"
    EndIf

    FWAlertInfo("IMC: " + AllTrim(Str(nImc, 10, 2)) + ;
        Chr(13) + "Classificacao: " + cClass + ;
        Chr(13) + "Obesidade (grau): " + cDegree, "Resultado do IMC")

Return Nil
