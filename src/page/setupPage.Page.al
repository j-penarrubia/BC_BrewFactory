namespace al.examen.final;

page 50100 setupPage
{
    ApplicationArea = All;
    AdditionalSearchTerms = 'setup, configuracion';
    Caption = 'Configuración de productos tipo Cerveza';
    PageType = Card;
    SourceTable = setup;
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            group(Informacion)
            {
                Caption = 'Instrucciones';

                field(TextoLargo; this.gTextoInformativo)
                {
                    ApplicationArea = All;
                    Caption = 'Información Importante:';
                    ToolTip = 'Instrucciones y localización de las páginas y demás elementos';
                    MultiLine = true;
                    Editable = false;
                    ExtendedDatatype = RichContent;
                    RowSpan = 5;
                    Style = Subordinate;
                    StyleExpr = true;
                }
            }
            group(General)
            {
                Caption = 'General';

                field(controlBorrado; Rec.controlBorrado)
                {
                    ToolTip = 'Especifica el tipo de borrado del registro, siendo por defecto el preprogramado por la app, o pudiendo aplicar un control propio mediante suscripción al evento';
                    Caption = 'Tipo de borrado del producto';
                    trigger OnValidate()
                    begin
                        rec.Modify();
                    end;
                }
            }
        }
    }
    var
        gTextoInformativo: Text;

    trigger OnOpenPage()
    var
    begin
        Rec.getC();

        this.gTextoInformativo := '<p><strong>- La página Lista de Órdenes Sin Registrar</strong> se encuentra fácilmente poniendo en el buscador "sin registrar".<br>' +
        '&nbsp;&nbsp;En esta página se añaden los datos y en la sección botones se encuentra el botón para enviarlas a la lista de ordenes registradas.</p>' +

        '<p><strong>- La página de Lista de Órdenes Registradas</strong> se encuentra buscando "fabricacion registrada".<br>' +
        '&nbsp;&nbsp;En esta página no se puede añadir ningún producto y está bloqueada la modificación de éstos en la card de detalles.</p>' +

        '<p><strong>- El campo calculado de productos</strong> está en la propia card de cada producto, aunque sólo funciona para las cervezas.</p>' +

        '<p><strong>- La página de configuración del reporte</strong> se abre poniendo en el buscador "report", y sólo tiene en cuenta los registros de la tabla de Órdenes Registradas.</p>' +

        '<p>Aquí abajo se encuentra el selector de control de borrado de los productos siendo posible modificar si se quiere hacer mediante suscripción o por extensión de tabla, para cambiarlo hay que activar la edición en esta card.</p>';
    end;
}