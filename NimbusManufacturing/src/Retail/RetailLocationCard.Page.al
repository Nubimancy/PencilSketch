namespace Nubimancy.Manufacturing.Retail;

page 83061 "Retail Location Card"
{
    Caption = 'Retail Location Card';
    PageType = Card;
    SourceTable = "Retail Location Profile";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the location code that this retail profile is associated with.';
                }
                field("Profile Name"; Rec."Profile Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of this retail location profile.';
                }
                field(Active; Rec.Active)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this retail location profile is active.';
                }
            }
            group("Demand & Inventory")
            {
                Caption = 'Demand & Inventory';

                field("Demand Pattern"; Rec."Demand Pattern")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the typical demand pattern for this retail location.';
                }
                field("Reorder Point"; Rec."Reorder Point")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the inventory level at which a reorder should be triggered for this location.';
                }
                field("Safety Stock"; Rec."Safety Stock")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the minimum safety stock level to maintain at this location.';
                }
                field("Display Capacity"; Rec."Display Capacity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum number of items that can be displayed at this retail location.';
                }
            }
            group(Geographic)
            {
                Caption = 'Geographic';

                field("City Code"; Rec."City Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the city code where this retail location is situated.';
                }
                field("Foot Traffic Rating"; Rec."Foot Traffic Rating")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the average foot traffic rating for this retail location.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Links; Links)
            {
                ApplicationArea = All;
            }
            systempart(Notes; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(AnalyzeDemand)
            {
                ApplicationArea = All;
                Caption = 'Analyze Demand';
                ToolTip = 'Analyze demand for this retail location.';
                Image = AnalysisView;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    RetailInventoryMgr: Codeunit "Retail Inventory Manager";
                begin
                    RetailInventoryMgr.AnalyzeDemand(Rec."Location Code");
                end;
            }
        }
    }
}
