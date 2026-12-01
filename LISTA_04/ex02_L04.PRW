#include "totvs.ch"

User Function ex02_L04()
    Local nCotacao := 0
    Local nDolares := 0
    Local nReais := 0
    Local cMsg := ""

    nCotacao := Val(FWInputBox("Informe a cotacao do dolar em reais", ""))
    nDolares := Val(FWInputBox("Informe a quantidade de dolares", ""))

    If nCotacao <= 0 .Or. nDolares < 0
        FWAlertWarning("A cotacao deve ser positiva e a quantidade nao pode ser negativa.", "Atencao")
        Return Nil
    EndIf

    nReais := nCotacao * nDolares
    cMsg := "Cotacao: R$ " + cValToChar(nCotacao) + CRLF
    cMsg += "Dolares: US$ " + cValToChar(nDolares) + CRLF
    cMsg += "Total convertido: R$ " + Transform(nReais, "@E 999,999,999.99")

    FWAlertInfo(cMsg, "Conversao de dolar")
Return Nil
