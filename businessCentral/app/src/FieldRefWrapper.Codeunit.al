codeunit 82578 "ADLSE FieldRef Wrapper"
{
    var
        FieldRef: FieldRef;
        FieldId: Integer;
        RemovedField: Boolean;

    procedure Init(RecRef: RecordRef; FldId: Integer)
    begin
        Clear(FieldRef);
        Clear(FieldId);
        Clear(RemovedField);

        FieldId := FldId;

        if RecRef.FieldExist(FieldId) or (FldId = 0) then // field 0 is timestamp
            FieldRef := RecRef.Field(FieldId)
        else
            RemovedField := true;
    end;

    procedure GetFieldRef(): FieldRef
    begin
        exit(FieldRef);
    end;

    procedure Number(): Integer
    begin
        exit(FieldId);
    end;

    procedure Type(): FieldType
    begin
        if not RemovedField then
            exit(FieldRef.Type)
        else
            exit(GetRemovedFieldType());
    end;

    procedure Length(): Integer
    begin
        if not RemovedField then
            exit(FieldRef.Length);
    end;

    procedure Name(): Text
    begin
        if not RemovedField then
            exit(FieldRef.Name)
        else
            exit(GetRemovedFieldName());
    end;

    procedure IsRemovedField(): Boolean
    begin
        exit(RemovedField);
    end;

    procedure GetRemovedFieldName(): Text
    begin
        exit('REMOVED');
    end;

    procedure GetRemovedFieldType(): FieldType
    begin
        exit(FieldRef.Type::Text);
    end;

    procedure GetRemovedFieldValue(): Variant
    begin
        exit('');
    end;
}