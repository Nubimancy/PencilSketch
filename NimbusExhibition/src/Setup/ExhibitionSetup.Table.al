namespace Nimbus.Exhibition.Setup;

/// <summary>
/// Exhibition Setup - configuration for Nimbus Exhibition module
/// </summary>
table 82000 ExhibitionSetup
{
    Caption = 'Exhibition Setup';
    DataClassification = CustomerContent;

    fields
    {
        field(1; PrimaryKey; Code[10])
        {
            Caption = 'Primary Key';
            DataClassification = SystemMetadata;
        }
        field(10; EnableTournamentManagement; Boolean)
        {
            Caption = 'Enable Tournament Management';
            DataClassification = CustomerContent;
        }
        field(11; EnableEducationalPrograms; Boolean)
        {
            Caption = 'Enable Educational Programs';
            DataClassification = CustomerContent;
        }
        field(12; EnablePatronageTracking; Boolean)
        {
            Caption = 'Enable Patronage Tracking';
            DataClassification = CustomerContent;
        }
        field(20; DefaultRegistrationLeadDays; Integer)
        {
            Caption = 'Default Registration Lead Days';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(100; LastModifiedBy; Code[50])
        {
            Caption = 'Last Modified By';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(101; LastModifiedDateTime; DateTime)
        {
            Caption = 'Last Modified Date Time';
            DataClassification = CustomerContent;
            Editable = false;
        }
    }

    keys
    {
        key(PK; PrimaryKey)
        {
            Clustered = true;
        }
    }

    trigger OnInsert()
    begin
        UpdateModificationInfo();
    end;

    trigger OnModify()
    begin
        UpdateModificationInfo();
    end;

    local procedure UpdateModificationInfo()
    begin
        LastModifiedBy := CopyStr(UserId(), 1, MaxStrLen(LastModifiedBy));
        LastModifiedDateTime := CurrentDateTime();
    end;

    procedure GetInstance(): Record ExhibitionSetup
    begin
        if not Get() then begin
            Init();
            Insert(true);
        end;
        exit(Rec);
    end;
}
