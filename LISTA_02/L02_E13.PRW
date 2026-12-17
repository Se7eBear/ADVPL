#include "totvs.ch"

User Function ex13_L02()
    Local nMultiplo := Val(FWInputBox("Informe o numero para buscar os multiplos", ""))
    Local nLimite   := Val(FWInputBox("Informe o limite", ""))
    Local nNum      := 0
    Local cMsg      := ""

    If nMultiplo <= 0 .Or. nLimite < 1 .Or. nMultiplo != Int(nMultiplo) .Or. nLimite != Int(nLimite)
        MsgAlert("Informe valores inteiros positivos.", "Atencao")
        MsgAlert("Informe valores positivos.", "Atencao")
        Return Nil
    EndIf

    For nNum := nMultiplo To nLimite Step nMultiplo
        cMsg += cValToChar(nNum) + " "
    Next nNum

    If Empty(cMsg)
        MsgAlert("Nao existem multiplos de " + cValToChar(nMultiplo) + ;
                 " ate " + cValToChar(nLimite) + ".", "Atencao")
    Else
        MsgInfo(cMsg, "Multiplos")
    EndIf
Return Nil
