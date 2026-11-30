#include "totvs.ch"

User Function desafio_L03()
    Local nAtualizados := 0
    Local nTotal       := 0
    Local nFalhas      := 0

    DbSelectArea("SB1")
    SB1->(DbSetOrder(1))
    SB1->(DbGoTop())

    While !SB1->(Eof())
        nTotal++

        If Empty(SB1->B1_ZZGRP)
            If RecLock("SB1", .F.)
                SB1->B1_ZZGRP := U_ex20_L03(SB1->B1_TIPO)
                SB1->(MsUnlock())
                nAtualizados++
            Else
                nFalhas++
            EndIf
        EndIf

        SB1->(DbSkip())
    EndDo

    FWAlertInfo("Produtos percorridos: " + cValToChar(nTotal) + CRLF + ;
            "Produtos atualizados: " + cValToChar(nAtualizados) + CRLF + ;
            "Falhas ao bloquear: " + cValToChar(nFalhas), "Fim")
Return Nil
