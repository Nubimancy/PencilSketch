namespace Nimbus.CoreFoundation.Setup;

using System.Globalization;

/// <summary>
/// General Setup table for Nimbus Core Foundation configuration
/// </summary>
table 80000 GeneralSetup
{
    Caption = 'General Setup';
    DataClassification = CustomerContent;

    fields
    {
        field(1; PrimaryKey; Code[10])
        {
            Caption = 'Primary Key';
            DataClassification = SystemMetadata;
        }
        field(10; DefaultRealmCode; Code[20])
        {
            Caption = 'Default Realm Code';
            DataClassification = CustomerContent;
            TableRelation = Realm;
        }
        field(11; EnablePortalGateways; Boolean)
        {
            Caption = 'Enable Portal Gateways';
            DataClassification = CustomerContent;
        }
        field(12; EnableMagicalCommunication; Boolean)
        {
            Caption = 'Enable Magical Communication';
            DataClassification = CustomerContent;
        }
        field(13; EnforceCommerceRules; Boolean)
        {
            Caption = 'Enforce Commerce Rules';
            DataClassification = CustomerContent;
        }
        field(20; DefaultLanguageCode; Code[10])
        {
            Caption = 'Default Language Code';
            DataClassification = CustomerContent;
            TableRelation = Language;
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

    /// <summary>
    /// Gets the singleton instance of General Setup
    /// </summary>
    procedure GetInstance(): Record GeneralSetup
    begin
        if not Get() then begin
            Init();
            Insert(true);
        end;
        exit(Rec);
    end;
}
