namespace Nubimancy.CoreFoundation.Trade;

page 80031 "Trade Restriction Card"
{
    ApplicationArea = All;
    Caption = 'Trade Restriction Card';
    PageType = Card;
    AboutTitle = 'About Trade Restriction';
    AboutText = 'View and edit detailed information for a trade restriction. Configure restriction types, severity levels, quantity limits, and effective dates. Navigate related records using the navigation pane.';
    SourceTable = "Trade Restriction";

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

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
                    MultiLine = true;
                    ToolTip = 'Specifies the restriction description.';
                }
            }
            group(Details)
            {
                Caption = 'Details';

                field("Quantity Limit"; Rec."Quantity Limit")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the quantity limit for Quantity Limited restrictions.';
                }
                field("Effective Date"; Rec."Effective Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the effective date.';
                }
                field("Expiry Date"; Rec."Expiry Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the expiry date.';
                }
                field(Active; Rec.Active)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this restriction is active.';
                }
            }
        }
    }
}
