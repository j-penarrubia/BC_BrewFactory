namespace al.examen.final;

report 50100 reportCervezas
{
    ApplicationArea = All;
    Caption = 'report Cervezas';
    UsageCategory = ReportsAndAnalysis;
    AdditionalSearchTerms = 'cursoal, examen, reporte cervezas';
    DefaultLayout = RDLC;
    RDLCLayout = './layout/informeCervezas.rdlc';
    dataset
    {
        dataitem(fabricationOrderRegistered; fabricationOrderRegistered)
        {
            column(id; id)
            {
            }
            column(Fechayhora; "Fecha y hora")
            {
            }
            column(idProducto; idProducto)
            {
            }
            column(Producto; Producto)
            {
            }
            column(Cantidad; Cantidad)
            {
            }
            column(Cliente; Cliente)
            {
            }
            column(NombreCliente; "Nombre Cliente")
            {
            }
            column(SystemCreatedAt; SystemCreatedAt)
            {
            }
            trigger OnPreDataItem()
            begin
                if cliente <> '' then
                    fabricationOrderRegistered.SetRange(cliente, Cliente);
                if idproducto <> '' then
                    fabricationOrderRegistered.SetRange(idProducto, idProducto);
                if this.gFechaFin <> 0D then
                    fabricationOrderRegistered.SetFilter("Fecha y hora", '<=%1', CreateDateTime(this.gFechaFin, 235959T));
                if this.gFechaInicio <> 0D then
                    if this.gFechaInicio <= DT2Date(CurrentDateTime) then
                        fabricationOrderRegistered.SetFilter("Fecha y hora", '>=%1', CreateDateTime(this.gFechaInicio, 0T));
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(options)
                {
                    Caption = 'Opciones de filtrado';

                    field(producto; fabricationOrderRegistered.idProducto)
                    {
                        ApplicationArea = All;
                        Caption = 'Producto';
                        ToolTip = 'Especifica el producto por el que deseas filtrar.';
                        TableRelation = Microsoft.Inventory.Item.Item."No." where("Item Category Code" = const('CERVEZA'));
                        trigger OnValidate()
                        begin
                            this.traerNombreProducto()
                        end;
                    }

                    field(nombreProducto; gnombreProducto)
                    {
                        ApplicationArea = All;
                        Caption = 'Nombre del Producto';
                        ToolTip = 'Nombre del producto seleccionado.';
                        Editable = false;
                    }
                    field(cliente; fabricationOrderRegistered.Cliente)
                    {
                        ApplicationArea = All;
                        Caption = 'Cliente';
                        ToolTip = 'Especifica el cliente por el que quieres filtrar.';
                        TableRelation = Microsoft.Sales.Customer.Customer."No.";
                        trigger OnValidate()
                        begin
                            this.traerNombreCliente()
                        end;
                    }
                    field(nombreCliente; gNombreCliente)
                    {
                        ApplicationArea = All;
                        Caption = 'Nombre del Cliente';
                        ToolTip = 'Nombre del cliente seleccionado.';
                        Editable = false;
                    }
                    field(FechaInicio; gFechaInicio)
                    {
                        ApplicationArea = All;
                        Caption = 'Fecha Inicio';
                        ToolTip = 'Especifica la fecha de inicio del filtro.';
                    }

                    field(FechaFin; gFechaFin)
                    {
                        ApplicationArea = All;
                        Caption = 'Fecha Fin';
                        ToolTip = 'Especifica la fecha de fin del filtro.';

                        trigger OnValidate()
                        begin
                            if (gFechaFin <> 0D) and (gFechaInicio <> 0D) then
                                if gFechaFin < gFechaInicio then
                                    Error('La fecha fin no puede ser anterior a la fecha inicio.');
                        end;
                    }
                }
            }
        }
        local procedure traerNombreProducto()
        var
            item: Record Microsoft.Inventory.Item.Item;
        begin
            if fabricationOrderRegistered.idProducto <> '' then begin
                if item.Get(fabricationOrderRegistered.idProducto) then
                    gNombreProducto := item.Description;
            end else
                gNombreProducto := '';
        end;

        local procedure traerNombreCliente()
        var
            customer: Record Microsoft.Sales.Customer.Customer;
        begin
            if fabricationOrderRegistered.Cliente <> '' then begin
                if customer.Get(fabricationOrderRegistered.Cliente) then
                    gNombreCLiente := customer.name;
            end else
                gNombreCliente := '';
        end;
    }
    var
        gNombreCliente: Text;
        gnombreProducto: Text;
        gFechaInicio: Date;
        gFechaFin: Date;
}
