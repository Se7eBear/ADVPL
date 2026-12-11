User Function ex18_L04()

    Private cCadastro := "Cadastro de curso"

    If Select("ZA3") == 0
        DbUseArea(.T., "TOPCONN", RetSqlName("ZA3"), "ZA3", .T., .F.)
    EndIf

    DbSelectArea("ZA3")
    DbSetOrder(1)

    AxInclui("ZA3", ZA3->(RecNo()), 3)

Return Nil
