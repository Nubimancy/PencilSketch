namespace Nubimancy.CoreFoundation.Cultural;

page 80020 "Commerce Rule List"
{
    ApplicationArea = All;
    Caption = 'Commerce Rules';
    PageType = List;
    AboutTitle = 'About Commerce Rules';
    AboutText = 'View and manage commerce rules for realms and cities. Use filters to find rules by realm, city, item category, or rule type. Configure blocking behavior and effective dates for compliance.';
    SourceTable = "Commerce Rule";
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
                    ToolTip = 'Specifies the realm this rule applies to.';
                }
                field("City Code"; Rec."City Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the city this rule applies to.';
                }
                field("Rule Type"; Rec."Rule Type")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the rule description.';
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item category this rule applies to.';
                }
                field(Blocked; Rec.Blocked)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether violations are blocked.';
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
