#include "totvs.ch"

User Function desafio_L03()
    Local aAreaSB1     := {}
    Local cFilSB1      := ""
    Local nAtualizados := 0
    Local nTotal       := 0
    Local nFalhas      := 0
    Local lAbriuSB1    := .F.

    If Select("SX2") == 0
        RpcSetEnv("99", "01")
    EndIf

    If Select("SB1") == 0
        DbUseArea(.T., "TOPCONN", RetSqlName("SB1"), "SB1", .T., .F.)
        lAbriuSB1 := .T.
    EndIf

    If Select("SB1") == 0
        FWAlertWarning("Nao foi possivel abrir a tabela SB1.", "Atencao")
        Return Nil
    EndIf

    DbSelectArea("SB1")
    aAreaSB1 := SB1->(GetArea())
    cFilSB1  := xFilial("SB1")
    SB1->(DbGoTop())

    While !SB1->(Eof())
        If SB1->B1_FILIAL == cFilSB1 .And. !SB1->(Deleted())
            nTotal++

            If Empty(SB1->B1_ZZGRP)
                If RecLock("SB1", .F.)
                    If Empty(SB1->B1_ZZGRP)
                        SB1->B1_ZZGRP := U_ex20_L03(SB1->B1_TIPO)
                        nAtualizados++
                    EndIf
                    SB1->(MsUnlock())
                Else
                    nFalhas++
                EndIf
            EndIf
        EndIf

        SB1->(DbSkip())
    EndDo

    If lAbriuSB1
        SB1->(DbCloseArea())
    Else
        RestArea(aAreaSB1)
    EndIf

    FWAlertInfo("Produtos percorridos: " + cValToChar(nTotal) + CRLF + ;
        "Produtos atualizados: " + cValToChar(nAtualizados) + CRLF + ;
        "Falhas ao bloquear: " + cValToChar(nFalhas), "Fim")
Return Nil
