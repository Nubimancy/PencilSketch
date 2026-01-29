namespace Nubimancy.Supply.Setup;

using Nubimancy.Supply.Logistics;

/// <summary>
/// Configuration page for Nimbus Supply module settings.
/// </summary>
page 81000 SupplySetup
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = SupplySetup;
    Caption = 'Supply Setup';
    InsertAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Enable Route Planning"; Rec."Enable Route Planning")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether route planning features are enabled.';
                }
                field("Enable Logistics Tracking"; Rec."Enable Logistics Tracking")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether logistics tracking features are enabled.';
                }
            }
            group(Defaults)
            {
                Caption = 'Defaults';

                field("Default Route Difficulty"; Rec."Default Route Difficulty")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default route difficulty code to use for new routes.';
                }
                field("Default Transport Mode"; Rec."Default Transport Mode")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default transport mode for new shipments.';
                }
                field("Auto-Calculate Route Costs"; Rec."Auto-Calculate Route Costs")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether to automatically calculate route costs based on difficulty levels.';
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec."Primary Key" := '';
            Rec.Insert();
        end;
    end;
}
