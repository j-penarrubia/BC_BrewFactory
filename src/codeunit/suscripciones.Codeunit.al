namespace al.examen.final;

codeunit 50102 suscripciones
{
    SingleInstance = true;

    [EventSubscriber(ObjectType::Table, Database::Microsoft.Inventory.Item.Item, OnBeforeDeleteProduct, '', false, false)]
    local procedure DatabaseMicrosoftInventoryItemItemOnBeforeDeleteProduct(var Rec: Record Microsoft.Inventory.Item.Item; var isHandled: Boolean)
    var
        fabricacionesPendientes: Record al.examen.final.fabricationOrder;
        fabricacionesRegistradas: Record al.examen.final.fabricationOrderRegistered;
        msg: Notification;
        deleteErr: Label 'No se puede eliminar este producto porque existe en la tabla fabricaciones';
        deleteOkMsg: Label 'El producto se ha eliminado con éxito';
    begin
        fabricacionesPendientes.SetLoadFields(idProducto);
        if fabricacionesPendientes.FindSet() then
            repeat
                if Rec."No." = fabricacionesPendientes.idProducto then
                    Error(deleteErr);
            until fabricacionesPendientes.Next() = 0;
        fabricacionesRegistradas.SetLoadFields(idProducto);
        if fabricacionesRegistradas.FindSet() then
            repeat
                if Rec."No." = fabricacionesRegistradas.idProducto then
                    Error(deleteErr);
            until fabricacionesRegistradas.Next() = 0;

        msg.Scope(NotificationScope::LocalScope);
        msg.Message := deleteOkMsg;
        msg.send();
    end;

}
