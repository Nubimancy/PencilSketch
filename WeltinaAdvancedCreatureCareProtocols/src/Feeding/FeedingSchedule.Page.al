namespace Nubimancy.CreatureCare.Feeding;

using Nubimancy.CreatureCare.Species;

page 56008 "Feeding Schedule"
{
    ApplicationArea = All;
    Caption = 'Feeding Schedule';
    PageType = List;
    AboutTitle = 'About Feeding Records';
    AboutText = 'Track daily feeding schedules including meal times, food items, quantities, consumption status, and supplements. Monitor health-adjusted feeding plans across different lifecycle stages to ensure optimal nutrition.';
    SourceTable = "Feeding Record";
    UsageCategory = Tasks;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique entry number.';
                }
                field("Resource No."; Rec."Resource No.")
                {
                    ApplicationArea = All;
                }
                field("Species Code"; Rec."Species Code")
                {
                    ApplicationArea = All;
                }
                field("Feeding Date"; Rec."Feeding Date")
                {
                    ApplicationArea = All;
                }
                field("Feeding Time"; Rec."Feeding Time")
                {
                    ApplicationArea = All;
                }
                field("Meal Number"; Rec."Meal Number")
                {
                    ApplicationArea = All;
                }
                field("Diet Type"; Rec."Diet Type")
                {
                    ApplicationArea = All;
                }
                field("Food Item"; Rec."Food Item")
                {
                    ApplicationArea = All;
                }
                field("Quantity"; Rec."Quantity")
                {
                    ApplicationArea = All;
                }
                field("Consumption Status"; Rec."Consumption Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the consumption status.';
                }
                field("Lifecycle Stage"; Rec."Lifecycle Stage")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the lifecycle stage at feeding time.';
                }
                field("Supplements"; Rec."Supplements")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies any supplements added.';
                }
                field("Special Care Notes"; Rec."Special Care Notes")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies any special care notes.';
                }
                field("Health Adjusted"; Rec."Health Adjusted")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether feeding was health-adjusted.';
                }
                field("Fed By"; Rec."Fed By")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
