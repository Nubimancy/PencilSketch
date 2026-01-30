namespace Nubimancy.PatronAuction.Sustainability;

page 57011 "Harvesting Log List"
{
    Caption = 'Harvesting Log List';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Harvesting Log";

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
                field("Species Code"; Rec."Species Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the species from which the component was harvested.';
                }
                field("Creature Code"; Rec."Creature Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the individual creature.';
                }
                field("Component Type"; Rec."Component Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of component harvested.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the quantity harvested.';
                }
                field("Harvest Date"; Rec."Harvest Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date of harvesting.';
                }
                field("Collection Method"; Rec."Collection Method")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the collection method used.';
                }
                field("Sustainability Certified"; Rec."Sustainability Certified")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this harvest is sustainability certified.';
                }
                field("Origin Region"; Rec."Origin Region")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the origin region.';
                }
            }
        }
    }
}
