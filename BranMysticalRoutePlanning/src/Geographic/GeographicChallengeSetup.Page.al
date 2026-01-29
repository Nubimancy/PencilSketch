namespace Nubimancy.MysticalRoute.Geographic;

/// <summary>
/// Configure difficulty ratings and modifiers per geographic challenge type.
/// </summary>
page 50000 "Geographic Challenge Setup"
{
    ApplicationArea = All;
    Caption = 'Geographic Challenge Setup';
    PageType = List;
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
                    ToolTip = 'Specifies the unique entry number for this geographic challenge setup.';
                }
                field("Challenge Type"; Rec."Challenge Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of geographic challenge (Floating, Underground, Volcanic, etc.).';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies a description of this geographic challenge configuration.';
                }
                field("Base Difficulty Points"; Rec."Base Difficulty Points")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the base difficulty points added by this challenge type.';
                }
                field("Elevation Modifier"; Rec."Elevation Modifier")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the additional difficulty modifier for elevation changes.';
                }
                field("Climate Modifier"; Rec."Climate Modifier")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the additional difficulty modifier for climate conditions.';
                }
                field("Magical Barrier Modifier"; Rec."Magical Barrier Modifier")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the additional difficulty modifier for magical barriers.';
                }
                field("Resulting Difficulty Level"; Rec."Resulting Difficulty Level")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the difficulty level that results from this challenge combination.';
                }
                field("Cost Multiplier"; Rec."Cost Multiplier")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the cost multiplier applied to routes with this challenge.';
                }
                field("Transit Time Factor"; Rec."Transit Time Factor")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the factor applied to transit time for routes with this challenge.';
                }
                field("Required Capability"; Rec."Required Capability")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies shipping agent capabilities required to traverse this challenge.';
                }
                field("Seasonal Variation"; Rec."Seasonal Variation")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this challenge difficulty varies by season.';
                }
            }
        }
    }
}
