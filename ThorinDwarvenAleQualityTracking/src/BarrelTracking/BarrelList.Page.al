namespace Nubimancy.AleQuality.BarrelTracking;

page 62040 "Barrel List"
{
    ApplicationArea = All;
    Caption = 'Barrel List';
    PageType = List;
    AboutTitle = 'About Barrel Assets';
    AboutText = 'View barrel fleet inventory with current status, location, preservation effectiveness, enchantment type, and re-enchantment schedules for ale quality management.';
    SourceTable = "Barrel Asset";
    CardPageId = "Barrel Lifecycle Card";
    UsageCategory = Lists;
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the barrel number.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the barrel description.';
                }
                field("Barrel Status"; Rec."Barrel Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current status of the barrel.';
                }
                field("Current Location Code"; Rec."Current Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies where the barrel is currently located.';
                }
                field("Current Preservation %"; Rec."Current Preservation %")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current preservation effectiveness.';
                }
                field("Current Preservation Level"; Rec."Current Preservation Level")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current preservation level category.';
                }
                field("Enchantment Type"; Rec."Enchantment Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the enchantment type on the barrel.';
                }
                field("Next Re-enchantment Date"; Rec."Next Re-enchantment Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when re-enchantment is next scheduled.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Notes; Notes)
            {
                ApplicationArea = All;
            }
            systempart(Links; Links)
            {
                ApplicationArea = All;
            }
        }
    }
}
