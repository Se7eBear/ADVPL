#include "totvs.ch"

User Function ex20_L03(cTipo)
    Local cGrupo := ""
    Local cTipoNorm := Upper(AllTrim(cTipo))

    If cTipoNorm == "MP"
        cGrupo := "Matéria Prima Produção"
    ElseIf cTipoNorm == "PA"
        cGrupo := "Produto para Comercialização"
    Else
        cGrupo := "Outros Produtos"
    EndIf
Return cGrupo
