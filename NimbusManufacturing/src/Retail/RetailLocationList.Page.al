namespace Nubimancy.Manufacturing.Retail;

page 83060 "Retail Location List"
{
    Caption = 'Retail Location Profiles';
    PageType = List;
    AboutTitle = 'About Retail Location Profiles';
    AboutText = 'View and manage retail location profiles. Use filters to find locations by demand pattern, city, or active status. Analyze demand and suggest inventory transfers. Drill down for details.';
    SourceTable = "Retail Location Profile";
    ApplicationArea = All;
    UsageCategory = Lists;
    CardPageId = "Retail Location Card";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Locations)
            {
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                }
                field("Profile Name"; Rec."Profile Name")
                {
                    ApplicationArea = All;
                }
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
                field("Foot Traffic Rating"; Rec."Foot Traffic Rating")
                {
                    ApplicationArea = All;
                }
                field("City Code"; Rec."City Code")
                {
                    ApplicationArea = All;
                }
                field(Active; Rec.Active)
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
                ToolTip = 'Analyze demand for the selected retail location.';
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
            action(SuggestTransfers)
            {
                ApplicationArea = All;
                Caption = 'Suggest Transfers';
                ToolTip = 'Suggest inventory transfers between retail locations based on stock levels and reorder points.';
                Image = TransferOrder;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    RetailInventoryMgr: Codeunit "Retail Inventory Manager";
                begin
                    RetailInventoryMgr.SuggestTransfers();
                end;
            }
        }
    }
}
