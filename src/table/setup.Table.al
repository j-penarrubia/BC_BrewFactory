namespace al.examen.final;

table 50100 setup
{
    Caption = 'setup';
    DataClassification = SystemMetadata;
    DataPerCompany = true;

    fields
    {
        field(1; id; Code[1])
        {
            Caption = 'id';
            AllowInCustomizations = Never;
        }
        field(10; filtroCerveza; Text[250])
        {
            Caption = 'filtrado para traer solo cerveza';
            DataClassification = CustomerContent;
            AllowInCustomizations = Never;
        }
        field(20; controlBorrado; Enum al.examen.final.tipoBorrado)
        {
            Caption = 'Control de Borrado';
            DataClassification = CustomerContent;
            AllowInCustomizations = Never;
            InitValue = "extension de tabla";
        }
        field(30; "No. Serie Fabricacion"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = Microsoft.Foundation.NoSeries."No. Series".Code;
            AllowInCustomizations = Never;
            Caption = 'Nº Serie Órdenes';
        }
    }
    keys
    {
        key(PK; id)
        {
            Clustered = true;
        }
    }

    trigger OnInsert()
    begin
        if Rec.id <> '' then
            Error(this.insertErr)
    end;

    internal procedure getC(): Boolean
    begin
        if not Rec.IsEmpty() then
            Rec.Get()
        else begin
            Rec.Init();
            Rec.Validate(id, '');
            Rec.crearFiltroCerveza();
            Rec.crearNumeracion();
            Rec.Insert(true);
        end;
        exit(true);
    end;

    internal procedure crearFiltroCerveza()
    var
        iniciarCategoriasProductos: Codeunit al.examen.final.starterCategoriasProductos;
    begin
        if Rec.filtroCerveza = '' then begin
            iniciarCategoriasProductos.crearCategorias();
            iniciarCategoriasProductos.crearProductos();
            Rec.filtroCerveza := (iniciarCategoriasProductos.CrearFiltroCervezaConFPB());
        end;
    end;

    internal procedure crearNumeracion()
    var
        iniciarNumeracion: Codeunit al.examen.final.starterCategoriasProductos;
    begin
        iniciarNumeracion.crearNumeracion();
        if Rec."No. Serie Fabricacion" = '' then
            Rec.Validate("No. Serie Fabricacion", 'FAB-ORDER')
    end;

    var
        insertErr: Label 'No se puede insertar un registro con un valor en el campo id en esta tabla';
}