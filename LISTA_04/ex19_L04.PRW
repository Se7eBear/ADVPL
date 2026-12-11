#include "totvs.ch"

User Function ex19_L04()

    Private cCadastro := "Cadastro de curso"

    AxCadastro("ZA3", cCadastro, "U_ex19del()")

Return Nil

User Function Ex19Del()
    FWAlertWarning("Nao e possivel excluir um curso cadastrado.", "Exclusao negada.")
Return .F.
