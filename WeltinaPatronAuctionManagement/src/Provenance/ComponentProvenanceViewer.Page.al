namespace Nubimancy.PatronAuction.Provenance;

page 57031 "Component Provenance Viewer"
{
    Caption = 'Component Provenance Viewer';
    PageType = List;
    AboutTitle = 'About Component Provenance';
    AboutText = 'View complete provenance history for auctioned components including source creature, collection details, origin region, conservation status, sustainability certification, transfer information, and authentication references for transparency and compliance.';
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Component Provenance";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the entry number.';
                }
                field("Lot No."; Rec."Lot No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the auction lot.';
                }
                field("Species Code"; Rec."Species Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the species.';
                }
                field("Creature Code"; Rec."Creature Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the creature.';
                }
                field("Component Type"; Rec."Component Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the component type.';
                }
                field("Collection Date"; Rec."Collection Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the collection date.';
                }
                field("Collection Method"; Rec."Collection Method")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the collection method.';
                }
                field("Origin Region"; Rec."Origin Region")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the origin region.';
                }
                field("Conservation Status"; Rec."Conservation Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the conservation status.';
                }
                field("Sustainability Certified"; Rec."Sustainability Certified")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies sustainability certification.';
                }
                field("Provenance Status"; Rec."Provenance Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the provenance status.';
                }
                field("Source Percentage"; Rec."Source Percentage")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the source percentage.';
                }
                field("Buyer No."; Rec."Buyer No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the buyer.';
                }
                field("Transfer Date"; Rec."Transfer Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the transfer date.';
                }
                field("Transfer Price"; Rec."Transfer Price")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the transfer price.';
                }
                field("Authentication Reference"; Rec."Authentication Reference")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the authentication reference.';
                }
            }
        }
    }
}
