namespace al.examen.final;

permissionset 50100 permisos
{
    Assignable = true;
    Permissions = tabledata setup = RIMD,
        table setup = X,
        tabledata fabricationOrder = RIMD,
        table fabricationOrder = X,
        page setupPage = X,
        tabledata fabricationOrderRegistered = RIMD,
        table fabricationOrderRegistered = X,
        codeunit funcionesReutilizables = X,
        codeunit starterCategoriasProductos = X,
        page fabricationOrderList = X,
        page fabricationOrderRegisteredList = X;
}