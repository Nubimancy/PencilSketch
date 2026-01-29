namespace Nubimancy.CreatureCare.Feeding;

using Nubimancy.CreatureCare.Species;

page 56008 "Feeding Schedule"
{
    ApplicationArea = All;
    Caption = 'Feeding Schedule';
    PageType = List;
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
                    ToolTip = 'Specifies the resource number of the creature.';
                }
                field("Species Code"; Rec."Species Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the species of the creature.';
                }
                field("Feeding Date"; Rec."Feeding Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date of the feeding.';
                }
                field("Feeding Time"; Rec."Feeding Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the time of the feeding.';
                }
                field("Meal Number"; Rec."Meal Number")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies which meal of the day this is.';
                }
                field("Diet Type"; Rec."Diet Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of diet provided.';
                }
                field("Food Item"; Rec."Food Item")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the specific food item provided.';
                }
                field("Quantity"; Rec."Quantity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the quantity of food provided.';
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
                    ToolTip = 'Specifies the keeper who performed the feeding.';
                }
            }
        }
    }
}
