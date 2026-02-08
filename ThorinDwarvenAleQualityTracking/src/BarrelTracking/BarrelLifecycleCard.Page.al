namespace Nubimancy.AleQuality.BarrelTracking;

page 62041 "Barrel Lifecycle Card"
{
    ApplicationArea = All;
    Caption = 'Barrel Lifecycle Card';
    PageType = Card;
    AboutTitle = 'About Barrel Lifecycle';
    AboutText = 'Manage individual barrel lifecycle including enchantment history, preservation measurements, re-enchantment count, total trips, and retirement details for ale quality tracking.';
    SourceTable = "Barrel Asset";

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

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
                field("Fixed Asset No."; Rec."Fixed Asset No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the linked fixed asset.';
                }
                field("Barrel Status"; Rec."Barrel Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current status.';
                }
                field("Current Location Code"; Rec."Current Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current location.';
                }
                field("Commissioned Date"; Rec."Commissioned Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date the barrel entered service.';
                }
                field("Total Trips"; Rec."Total Trips")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies total delivery trips completed.';
                }
            }
            group(Enchantment)
            {
                Caption = 'Enchantment';

                field("Enchantment Date"; Rec."Enchantment Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date of the last enchantment.';
                }
                field("Enchantment Type"; Rec."Enchantment Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the enchantment type.';
                }
                field("Expected Lifespan (Days)"; Rec."Expected Lifespan (Days)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the expected enchantment lifespan.';
                }
                field("Re-enchantment Count"; Rec."Re-enchantment Count")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies how many times re-enchanted.';
                }
                field("Next Re-enchantment Date"; Rec."Next Re-enchantment Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the next scheduled re-enchantment.';
                }
            }
            group(Preservation)
            {
                Caption = 'Preservation';

                field("Current Preservation %"; Rec."Current Preservation %")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies current preservation effectiveness.';
                }
                field("Current Preservation Level"; Rec."Current Preservation Level")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the preservation level category.';
                }
                field("Last Measurement Date"; Rec."Last Measurement Date")
                {
                    ApplicationArea = All;
                }
            }
            group(Retirement)
            {
                Caption = 'Retirement';

                field("Retirement Date"; Rec."Retirement Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the retirement date.';
                }
                field("Retirement Reason"; Rec."Retirement Reason")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the reason for retirement.';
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
