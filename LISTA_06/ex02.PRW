User Function A410EXC()
    Local lRet := .T.

    If SC5->C5_XTPINC == "2"
        FWAlertWarning("Pedidos com Tipo de Inclusao 'Automatico' nao podem ser excluidos.", "Exclusao bloqueada")
        lRet := .F.
    EndIf
Return lRet
