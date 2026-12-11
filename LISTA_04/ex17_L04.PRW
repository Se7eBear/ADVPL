User Function ex17_L04()

    Private cCadastro := "Cadastro de Alunos"

    If Select("ZA2") == 0
        DbUseArea(.T., "TOPCONN", RetSqlName("ZA2"), "ZA2", .T., .F.)
    EndIf

    DbSelectArea("ZA2")
    DbSetOrder(1)

    AxInclui("ZA2", ZA2->(RecNo()), 3) // 5 exclui 4 altera 3 inclui

Return Nil
