namespace Nubimancy.Manufacturing.Retail;

page 83060 "Retail Location List"
{
    Caption = 'Retail Location Profiles';
    PageType = List;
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
                    ToolTip = 'Specifies the location code that this retail profile is associated with.';
                }
                field("Profile Name"; Rec."Profile Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of this retail location profile.';
                }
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
                field("Foot Traffic Rating"; Rec."Foot Traffic Rating")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the average foot traffic rating for this retail location.';
                }
                field("City Code"; Rec."City Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the city code where this retail location is situated.';
                }
                field(Active; Rec.Active)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this retail location profile is active.';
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
