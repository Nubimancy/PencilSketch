namespace Nubimancy.CaravanFestival.Profitability;

page 52021 "Route Cost Component Subpage"
{
    ApplicationArea = All;
    Caption = 'Route Cost Components';
    PageType = ListPart;
    SourceTable = "Route Cost Component";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Component Type"; Rec."Component Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of cost component.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the description.';
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the cost amount.';
                }
                field("Cost Pct of Total"; Rec."Cost Pct of Total")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the percentage of total cost.';
                }
            }
        }
    }
}
