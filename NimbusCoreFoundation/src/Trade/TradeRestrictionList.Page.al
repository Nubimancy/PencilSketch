namespace Nubimancy.CoreFoundation.Trade;

page 80030 "Trade Restriction List"
{
    ApplicationArea = All;
    Caption = 'Trade Restrictions';
    CardPageId = "Trade Restriction Card";
    Editable = false;
    PageType = List;
    AboutTitle = 'About Trade Restrictions';
    AboutText = 'View and manage trade restrictions across realms and item categories. Use filters to find specific restrictions by realm, item type, or restriction severity and drill down for detailed configuration.';
    SourceTable = "Trade Restriction";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Country/Region Code"; Rec."Country/Region Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the realm.';
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item category.';
                }
                field("Restriction Type"; Rec."Restriction Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the restriction type.';
                }
                field("Restriction Severity"; Rec."Restriction Severity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the severity level.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the restriction description.';
                }
                field(Active; Rec.Active)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this restriction is active.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Notes; Notes)
            {
                ApplicationArea = All;
            }
        }
    }
}
