namespace Nubimancy.Manufacturing.Retail;

page 83061 "Retail Location Card"
{
    Caption = 'Retail Location Card';
    PageType = Card;
    AboutTitle = 'About Retail Location Profile';
    AboutText = 'View and edit detailed information for a retail location profile. Configure demand patterns, inventory settings, reorder points, safety stock, and geographic details. Navigate related records using the navigation pane.';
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
                }
                field("Profile Name"; Rec."Profile Name")
                {
                    ApplicationArea = All;
                }
                field(Active; Rec.Active)
                {
                    ApplicationArea = All;
                }
            }
            group("Demand & Inventory")
            {
                Caption = 'Demand & Inventory';

                field("Demand Pattern"; Rec."Demand Pattern")
                {
                    ApplicationArea = All;
                }
                field("Reorder Point"; Rec."Reorder Point")
                {
                    ApplicationArea = All;
                }
                field("Safety Stock"; Rec."Safety Stock")
                {
                    ApplicationArea = All;
                }
                field("Display Capacity"; Rec."Display Capacity")
                {
                    ApplicationArea = All;
                }
            }
            group(Geographic)
            {
                Caption = 'Geographic';

                field("City Code"; Rec."City Code")
                {
                    ApplicationArea = All;
                }
                field("Foot Traffic Rating"; Rec."Foot Traffic Rating")
                {
                    ApplicationArea = All;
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
