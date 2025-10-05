namespace Nimbus.Supply.Setup;

using Nimbus.CoreFoundation.Cities.Management;

/// <summary>
/// Supply Setup - configuration for Nimbus Supply module
/// </summary>
table 81000 SupplySetup
{
    Caption = 'Supply Setup';
    DataClassification = CustomerContent;

    fields
    {
        field(1; PrimaryKey; Code[10])
        {
            Caption = 'Primary Key';
            DataClassification = SystemMetadata;
        }
        field(10; DefaultHomeCityCode; Code[20])
        {
            Caption = 'Default Home City Code';
            DataClassification = CustomerContent;
            TableRelation = City;
        }
        field(11; EnablePortalShipping; Boolean)
        {
            Caption = 'Enable Portal Shipping';
            DataClassification = CustomerContent;
        }
        field(12; EnableMagicalPreservation; Boolean)
        {
            Caption = 'Enable Magical Preservation';
            DataClassification = CustomerContent;
        }
        field(13; EnableCaravanScheduling; Boolean)
        {
            Caption = 'Enable Caravan Scheduling';
            DataClassification = CustomerContent;
        }
        field(20; DefaultTransitBufferDays; Integer)
        {
            Caption = 'Default Transit Buffer Days';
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

    procedure GetInstance(): Record SupplySetup
    begin
        if not Get() then begin
            Init();
            Insert(true);
        end;
        exit(Rec);
    end;
}
