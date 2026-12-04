
#include "totvs.ch"

User Function ex05_L04()

    Local nDias := Val(FWInputBox("quantos dias alugou"))
    Local nDiaria := nDias * 60
    Local nQuilome := Val(FWInputBox("Quantos Km rodou?"))
    Local nKmrodado := nQuilome * 0.15
    Local nTotal := nDiaria + nKmrodado

    Fwalertinfo("Valor da diaria: R$ " + cValToChar(nDiaria) + CRLF + ;
    "Valor dos KMs: R$ " + cValToChar(nKmrodado) + CRLF + ;
    "Total a pagar: R$ " + cValToChar(nTotal), "Total a pagar")

Return Nil
