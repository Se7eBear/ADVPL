#include "totvs.ch"

User Function ex20_L03(cTipo)
    Local cGrupo := ""
    Local cTipoNorm := Upper(AllTrim(cTipo))

    If cTipoNorm == "MP"
        cGrupo := "Materia Prima Producao"
    ElseIf cTipoNorm == "PA"
        cGrupo := "Produto para Comercializacao"
    Else
        cGrupo := "Outros Produtos"
    EndIf
Return cGrupo
