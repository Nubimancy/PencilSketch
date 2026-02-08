namespace Nubimancy.PatronAuction.Sustainability;

page 57011 "Harvesting Log List"
{
    Caption = 'Harvesting Log List';
    PageType = List;
    AboutTitle = 'About Harvesting Logs';
    AboutText = 'Record all component harvesting activities including species, creature, collection methods, quantities, and sustainability certifications. Maintains complete provenance tracking from collection to market for ethical trade compliance.';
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
                }
                field("Creature Code"; Rec."Creature Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the individual creature.';
                }
                field("Component Type"; Rec."Component Type")
                {
                    ApplicationArea = All;
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                }
                field("Harvest Date"; Rec."Harvest Date")
                {
                    ApplicationArea = All;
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
