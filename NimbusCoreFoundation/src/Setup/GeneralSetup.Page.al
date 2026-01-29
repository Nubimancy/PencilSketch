namespace Nubimancy.CoreFoundation.Setup;

page 80000 "General Setup"
{
    ApplicationArea = All;
    Caption = 'Nubimancy General Setup';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    SourceTable = "General Setup";
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Default Climate Zone"; Rec."Default Climate Zone")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default climate zone used when no realm or city override exists.';
                }
                field("City Code Mandatory"; Rec."City Code Mandatory")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether a City Code is required on Customer, Vendor, and Location records.';
                }
            }
            group(Features)
            {
                Caption = 'Features';

                field("Enable Trade Compliance"; Rec."Enable Trade Compliance")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether real-time trade compliance validation is active on sales orders.';
                }
                field("Enable Lunar Cycle Alerts"; Rec."Enable Lunar Cycle Alerts")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether lunar cycle business impact alerts are generated automatically.';
                }
            }
            group(Defaults)
            {
                Caption = 'Defaults';

                field("Default Guild Type"; Rec."Default Guild Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default guild type assigned to new guilds.';
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;
    end;
}
