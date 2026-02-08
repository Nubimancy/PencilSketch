namespace Nubimancy.CoreFoundation.Cultural;

page 80050 "Trade Relationship Matrix"
{
    ApplicationArea = All;
    Caption = 'Trade Relationship Matrix';
    PageType = List;
    AboutTitle = 'About Trade Relationship Matrix';
    AboutText = 'View and manage trade relationships between cities. Use filters to find relationships by origin, destination, status, or risk level. Monitor trade volumes and distances to optimize supply routes.';
    SourceTable = "Trade Relationship";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("From City Code"; Rec."From City Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the origin city.';
                }
                field("To City Code"; Rec."To City Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the destination city.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the relationship status.';
                }
                field("Trade Volume"; Rec."Trade Volume")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the trade volume.';
                }
                field("Distance (km)"; Rec."Distance (km)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the distance.';
                }
                field("Risk Level"; Rec."Risk Level")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the risk level.';
                }
                field("Primary Goods"; Rec."Primary Goods")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the primary goods.';
                }
            }
        }
    }
}
