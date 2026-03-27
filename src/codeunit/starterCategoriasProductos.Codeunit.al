namespace al.examen.final;

codeunit 50100 starterCategoriasProductos
{
    internal procedure crearCategorias()
    var
        categoria: Record Microsoft.Inventory.Item."Item Category";
    begin
        categoria.SetRange(Code, 'CERVEZA');
        if not categoria.FindFirst() then begin
            categoria.Init();
            categoria.Validate(Code, 'CERVEZA');
            categoria.Validate(Description, 'Cerveza');
            categoria.Insert(true);
        end;
    end;

    internal procedure crearProductos()
    var
        item: Record Microsoft.Inventory.Item.Item;
        productos: List of [Text];
        productoData: List of [Text];
        producto: Text;
    begin
        crearCategorias();

        productos.Add('Estrella Galicia|CERVEZA');
        productos.Add('Mahou Clásica|CERVEZA');
        productos.Add('San Miguel|CERVEZA');
        productos.Add('Ámbar Export|CERVEZA');
        productos.Add('Alhambra Reserva 1925|CERVEZA');
        productos.Add('Moritz Tostada|CERVEZA');
        productos.Add('Guinness Draught|CERVEZA');
        productos.Add('Leffe|CERVEZA');
        productos.Add('Mahou Negra|CERVEZA');

        foreach producto in productos do begin
            Clear(item);
            productoData := producto.Split('|');
            item.SetRange(Description, productoData.Get(1));
            if not item.FindFirst() then begin
                item.Init();
                item.Validate(Description, productoData.Get(1));
                item.Validate("Item Category Code", productoData.Get(2));
                item.Insert(true);
            end;
        end;
    end;

    internal procedure CrearFiltroCervezaConFPB(): Text
    var
        Item: Record Microsoft.Inventory.Item.Item;
        filterPageBuilder: FilterPageBuilder;
        FiltroTexto: Text;
        TableName: Text[30];
    begin
        TableName := 'Item';

        filterPageBuilder.AddRecord(TableName, Item);
        filterPageBuilder.AddFieldNo(TableName, Item.FieldNo("Item Category Code"), 'CERVEZA');


        Item.SetView(filterPageBuilder.GetView(TableName));
        Item.FilterGroup(-1);
        Item.SetFilter("Item Category Code", 'CERVEZA');
        Item.FilterGroup(0);
        FiltroTexto := Item.GetView(false);
        exit(FiltroTexto);
    end;

    internal procedure crearNumeracion()
    var
        NoSeries: Record Microsoft.Foundation.NoSeries."No. Series";
        NoSeriesAumento: Record Microsoft.Foundation.NoSeries."No. Series Line";
    begin
        if not NoSeries.Get('FAB-ORDER') then begin
            NoSeries.Init();
            NoSeries.Code := 'FAB-ORDER';
            NoSeries.Description := 'Órdenes de Fabricación';
            NoSeries."Default Nos." := true;
            NoSeries.Insert();
        end;

        NoSeriesAumento.SetRange("Series Code", 'FAB-ORDER');
        if NoSeriesAumento.IsEmpty() then begin
            NoSeriesAumento.Init();
            NoSeriesAumento."Series Code" := 'FAB-ORDER';
            NoSeriesAumento."Starting No." := 'FAB-00001';
            NoSeriesAumento."Ending No." := 'FAB-99999';
            NoSeriesAumento."Increment-by No." := 1;
            NoSeriesAumento.Insert();
        end;
    end;
}