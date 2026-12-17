#include "topconn.ch"
#include "totvs.ch"

User Function ex04_L03()

    Local cAlias := GetNextAlias()
    Local cMsg   := ""

    If Select("SX2") == 0
        RpcSetEnv("99", "01")
    EndIf

    BeginSql Alias cAlias
        SELECT B1_DESC
          FROM %table:SB1% SB1
         INNER JOIN %table:SBM% SBM
            ON BM_FILIAL = %xFilial:SBM%
           AND BM_GRUPO  = B1_GRUPO
           AND SBM.%NotDel%
         WHERE B1_FILIAL = %xFilial:SB1%
           AND UPPER(BM_DESC) LIKE '%%PEL%%CULA%%'
           AND SB1.%NotDel%
         ORDER BY B1_DESC
    EndSql

    While !(cAlias)->(EOF())
        cMsg += CRLF + AllTrim((cAlias)->B1_DESC)
        (cAlias)->(DbSkip())
    EndDo
    (cAlias)->(DbCloseArea())

    If !Empty(cMsg)
        FwAlertInfo(cMsg, "Produtos - Peliculas")
    Else
        FwAlertInfo("Nenhum produto encontrado no grupo Peliculas.", "Atencao")
    EndIf
Return Nil

// SELECT B1_DESC
//   FROM SB1990 SB1
//  INNER JOIN SBM990 SBM
//     ON BM_GRUPO = B1_GRUPO
//    AND SBM.D_E_L_E_T_ = ' '
//  WHERE SB1.D_E_L_E_T_ = ' '
//    AND UPPER(BM_DESC) LIKE '%PEL%CULA%'
//  ORDER BY B1_DESC
