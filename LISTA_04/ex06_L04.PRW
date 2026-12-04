#include "totvs.ch"

User Function ex06_L04()

    Local cUser := FWInputBox("Login")
    Local cSenha := FWInputBox("Senha")
    Local cUserAdmin := "admin"
    Local cSenhaTrue := "Senha"

    If cUser == cUserAdmin
        If cSenha == cSenhaTrue
            FWAlertInfo("Acesso permitido!", "Tela de login")
        Else
            FWAlertWarning("Usuario ou senha invalido.")
        EndIf
    Else
        FWAlertWarning("Usuario ou senha invalido.")
    EndIf

Return Nil
