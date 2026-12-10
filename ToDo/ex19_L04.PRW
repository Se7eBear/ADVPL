#include "totvs.ch"

User Function ex18_L04()
    AxCadastro("ZA3", "Cadastro de Cursos", "U_VldDelCurso()")
Return Nil

User Function VldDelCurso()
    FWAlertWarning("Nao e possivel excluir um curso cadastrado.", "Exclusao bloqueada")
Return .F.
