namespace Nubimancy.MultiHabitat.Integration;

/// <summary>
/// Represents a migration corridor — a defined path between two locations used by
/// a creature species during seasonal migration. Inserting or modifying a corridor
/// fires MigrationEventPublisher.OnCreatureMigrationUpdated so that
/// BranMysticalRoutePlanning automatically receives hazard flags on affected routes.
/// </summary>
table 58032 MigrationCorridor
{
    Caption = 'Migration Corridor';
    DataClassification = CustomerContent;
    LookupPageId = MigrationCorridorList;
    DrillDownPageId = MigrationCorridorList;

    fields
    {
        field(1; CorridorCode; Code[20])
        {
            Caption = 'Corridor Code';
            NotBlank = true;
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the unique code for this migration corridor.';
        }
        field(10; SpeciesCode; Code[20])
        {
            Caption = 'Species Code';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the species undergoing migration through this corridor.';
        }
        field(20; CorridorFrom; Code[20])
        {
            Caption = 'Corridor From';
            DataClassification = CustomerContent;
            TableRelation = Location.Code;
            ToolTip = 'Specifies the origin location code of this migration corridor.';
        }
        field(21; CorridorTo; Code[20])
        {
            Caption = 'Corridor To';
            DataClassification = CustomerContent;
            TableRelation = Location.Code;
            ToolTip = 'Specifies the destination location code of this migration corridor.';
        }
        field(30; Severity; Integer)
        {
            Caption = 'Severity';
            DataClassification = CustomerContent;
            MinValue = 1;
            MaxValue = 5;
            ToolTip = 'Specifies the hazard severity on a 1-5 scale (1 = minor, 5 = critical).';
        }
        field(40; MigrationDate; Date)
        {
            Caption = 'Migration Date';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the date on which the migration event was observed or updated.';
        }
        field(50; Notes; Text[250])
        {
            Caption = 'Notes';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies free-text context for route planners.';
        }
    }

    keys
    {
        key(PK; CorridorCode)
        {
            Clustered = true;
        }
        key(SpeciesKey; SpeciesCode, MigrationDate) { }
        key(CorridorKey; CorridorFrom, CorridorTo) { }
    }

    fieldgroups
    {
        fieldgroup(DropDown; CorridorCode, SpeciesCode, CorridorFrom, CorridorTo, Severity, MigrationDate) { }
    }

    trigger OnInsert()
    begin
        PublishMigrationUpdated();
    end;

    trigger OnModify()
    begin
        PublishMigrationUpdated();
    end;

    local procedure PublishMigrationUpdated()
    var
        Publisher: Codeunit MigrationEventPublisher;
    begin
        Publisher.PublishMigrationUpdated(SpeciesCode, CorridorFrom, CorridorTo, Severity, MigrationDate, Notes);
    end;
}
