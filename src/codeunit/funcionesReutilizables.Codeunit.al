namespace al.examen.final;

codeunit 50101 funcionesReutilizables
{
    internal procedure Registrar(): Integer
    var
        sinRegistrar: Record al.examen.final.fabricationOrder;
        registradas: Record al.examen.final.fabricationOrderRegistered;
        borrados: integer;
    begin
        sinRegistrar.SetCurrentKey(Registrar);
        sinRegistrar.SetRange(Registrar, true);
        if sinRegistrar.FindSet() then begin
            borrados := sinRegistrar.Count();
            repeat
                clear(registradas);
                registradas.TransferFields(sinRegistrar, true, true);
                sinRegistrar.CalcFields(Observaciones);
                registradas.observaciones := sinRegistrar.Observaciones;
                registradas.insert(true);
                sinRegistrar.Delete(true);
            until sinRegistrar.Next() = 0;
        end;
        exit(borrados);
    end;

    internal procedure blobFuncionSobrecargada() returnValue: Text
    var
        recSinRegistrar: Record al.examen.final.fabricationOrder;
        InStr: InStream;
        tb: TextBuilder;
    begin
        if not recSinRegistrar.Observaciones.HasValue then begin
            tb.Append('');
            exit(tb.ToText());
        end;
        recSinRegistrar.CalcFields(Observaciones);
        recSinRegistrar.Observaciones.CreateInStream(InStr, TextEncoding::UTF8);
        while not InStr.EOS() do begin
            InStr.ReadText(returnValue);
            tb.Append(returnValue);
        end;

    end;

    internal procedure blobFuncionSobrecargada(registroBlob: Record al.examen.final.fabricationOrderRegistered) returnValue: Text
    var
        InStr: InStream;
        tb: TextBuilder;
    begin
        if not registroBlob.Observaciones.HasValue then begin
            tb.Append('');
            exit(tb.ToText());
        end;
        registroBlob.CalcFields(Observaciones);
        registroBlob.Observaciones.CreateInStream(InStr, TextEncoding::UTF8);
        while not InStr.EOS() do begin
            InStr.ReadText(returnValue);
            tb.Append(returnValue);
        end;
        exit(tb.ToText());
    end;

    internal procedure blobFuncionSobrecargada(registroBlob: Record al.examen.final.fabricationOrder) returnValue: Text     //ESTA FUNCIÓN HA CAMBIADO PARA CORREGIR EL BUG
    var
        InStr: InStream;
        tb: TextBuilder;
    begin
        if not registroBlob.Observaciones.HasValue then begin
            tb.Append('');
            exit(tb.ToText());
        end;
        registroBlob.CalcFields(Observaciones);
        registroBlob.Observaciones.CreateInStream(InStr, TextEncoding::UTF8);
        while not InStr.EOS() do begin
            InStr.ReadText(returnValue);
            tb.Append(returnValue);
        end;
        exit(tb.ToText());
    end;


    internal procedure blobFuncionSobrecargada(registroActual: Record al.examen.final.fabricationOrder; blobAnterior: Text): Notification   //ESTA FUNCIÓN  HA REFACTORIZADO EL NOMBRE DE SUS VARIABLES PARA MEJORAR LA LEGIBILIDAD
    var
        notif: Notification;
        actualTexto: Text;
    begin
        actualTexto := this.blobFuncionSobrecargada(registroActual);

        if (actualTexto <> blobAnterior) and (blobAnterior <> '') then
            notif := this.crearNotificacionCambioblob(actualTexto, blobAnterior);

        exit(notif);
    end;

    internal procedure crearNotificacionCambioBlob(actual: text; anterior: Text): Notification
    var
        notif: Notification;
        textoMsg: Label 'El texto ha cambiado su contenido de: "%1" a "%2"', Comment = '%1 = Valor anterior, %2 = Valor nuevo';
    begin
        notif.Message(StrSubstNo(textoMsg, anterior, actual));
        exit(notif);
    end;
}