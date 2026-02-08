namespace Nubimancy.MysticalRoute.Geographic;

/// <summary>
/// Configure difficulty ratings and modifiers per geographic challenge type.
/// </summary>
page 50000 "Geographic Challenge Setup"
{
    ApplicationArea = All;
    Caption = 'Geographic Challenge Setup';
    PageType = List;
    AboutTitle = 'About Geographic Challenges';
    AboutText = 'Configure geographic challenge types with difficulty ratings, elevation modifiers, climate modifiers, magical barrier modifiers, cost multipliers, transit time factors, and required capabilities.';
    SourceTable = "Geographic Challenge Setup";
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                }
                field("Challenge Type"; Rec."Challenge Type")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("Base Difficulty Points"; Rec."Base Difficulty Points")
                {
                    ApplicationArea = All;
                }
                field("Elevation Modifier"; Rec."Elevation Modifier")
                {
                    ApplicationArea = All;
                }
                field("Climate Modifier"; Rec."Climate Modifier")
                {
                    ApplicationArea = All;
                }
                field("Magical Barrier Modifier"; Rec."Magical Barrier Modifier")
                {
                    ApplicationArea = All;
                }
                field("Resulting Difficulty Level"; Rec."Resulting Difficulty Level")
                {
                    ApplicationArea = All;
                }
                field("Cost Multiplier"; Rec."Cost Multiplier")
                {
                    ApplicationArea = All;
                }
                field("Transit Time Factor"; Rec."Transit Time Factor")
                {
                    ApplicationArea = All;
                }
                field("Required Capability"; Rec."Required Capability")
                {
                    ApplicationArea = All;
                }
                field("Seasonal Variation"; Rec."Seasonal Variation")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
