namespace Nimbus.CoreFoundation.Setup;

/// <summary>
/// General Setup page for Nimbus Core Foundation configuration
/// </summary>
page 80000 GeneralSetup
{
    Caption = 'General Setup';
    PageType = Card;
    SourceTable = GeneralSetup;
    InsertAllowed = false;
    DeleteAllowed = false;
    UsageCategory = Administration;
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';

                field(DefaultRealmCode; Rec.DefaultRealmCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default realm code for new records.';
                }
                field(DefaultLanguageCode; Rec.DefaultLanguageCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default language code.';
                }
            }
            group(Features)
            {
                Caption = 'Features';

                field(EnablePortalGateways; Rec.EnablePortalGateways)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether portal gateway functionality is enabled.';
                }
                field(EnableMagicalCommunication; Rec.EnableMagicalCommunication)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether magical communication features are enabled.';
                }
                field(EnforceCommerceRules; Rec.EnforceCommerceRules)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether commerce rules should be enforced.';
                }
            }
            group(Information)
            {
                Caption = 'Information';

                field(LastModifiedBy; Rec.LastModifiedBy)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies who last modified this record.';
                }
                field(LastModifiedDateTime; Rec.LastModifiedDateTime)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when this record was last modified.';
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert(true);
        end;
    end;
}
