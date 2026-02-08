namespace Nubimancy.CoreFoundation.Setup;

page 80000 "General Setup"
{
    ApplicationArea = All;
    Caption = 'Nubimancy General Setup';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    AboutTitle = 'About Nubimancy General Setup';
    AboutText = 'Configure system-wide settings for Nubimancy Core Foundation. Manage default values, enable or disable features like trade compliance and lunar cycle alerts, and configure general behavior.';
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
                }
                field("City Code Mandatory"; Rec."City Code Mandatory")
                {
                    ApplicationArea = All;
                }
            }
            group(Features)
            {
                Caption = 'Features';

                field("Enable Trade Compliance"; Rec."Enable Trade Compliance")
                {
                    ApplicationArea = All;
                }
                field("Enable Lunar Cycle Alerts"; Rec."Enable Lunar Cycle Alerts")
                {
                    ApplicationArea = All;
                }
            }
            group(Defaults)
            {
                Caption = 'Defaults';

                field("Default Guild Type"; Rec."Default Guild Type")
                {
                    ApplicationArea = All;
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
