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
    AboutTitle = 'About Supply Setup';
    AboutText = 'Configure system-wide settings for Nimbus Supply module. Enable or disable features like route planning and logistics tracking, and set default values for routes and transport modes.';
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
                }
                field("Enable Logistics Tracking"; Rec."Enable Logistics Tracking")
                {
                    ApplicationArea = All;
                }
            }
            group(Defaults)
            {
                Caption = 'Defaults';

                field("Default Route Difficulty"; Rec."Default Route Difficulty")
                {
                    ApplicationArea = All;
                }
                field("Default Transport Mode"; Rec."Default Transport Mode")
                {
                    ApplicationArea = All;
                }
                field("Auto-Calculate Route Costs"; Rec."Auto-Calculate Route Costs")
                {
                    ApplicationArea = All;
                }
            }
            group(RouteCostMultipliers)
            {
                Caption = 'Route Cost Multipliers (Legacy - Deprecated)';
                Visible = false;

                field("Green Difficulty Cost Multiplier"; Rec."Green Difficulty Cost Multiplier")
                {
                    ApplicationArea = All;
                }
                field("Yellow Difficulty Cost Multiplier"; Rec."Yellow Difficulty Cost Multiplier")
                {
                    ApplicationArea = All;
                }
                field("Orange Difficulty Cost Multiplier"; Rec."Orange Difficulty Cost Multiplier")
                {
                    ApplicationArea = All;
                }
                field("Red Difficulty Cost Multiplier"; Rec."Red Difficulty Cost Multiplier")
                {
                    ApplicationArea = All;
                }
            }
            group(ShipmentCostMultipliers)
            {
                Caption = 'Route Cost Multipliers';

                field("Easy Difficulty Cost Multiplier"; Rec."Easy Difficulty Cost Multiplier")
                {
                    ApplicationArea = All;
                }
                field("Moderate Difficulty Cost Multiplier"; Rec."Moderate Difficulty Cost Multiplier")
                {
                    ApplicationArea = All;
                }
                field("Difficult Cost Multiplier"; Rec."Difficult Cost Multiplier")
                {
                    ApplicationArea = All;
                }
                field("Hazardous Cost Multiplier"; Rec."Hazardous Cost Multiplier")
                {
                    ApplicationArea = All;
                }
                field("Extreme Cost Multiplier"; Rec."Extreme Cost Multiplier")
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
            Rec."Primary Key" := '';
            Rec.Insert();
        end;
    end;
}
