namespace Nubimancy.PortalShop.Optimization;

page 61008 "Shop Profile Card"
{
    Caption = 'Shop Profile Card';
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "Shop Profile";

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Location Code"; Rec."Location Code")
                {
                    Caption = 'Location Code';
                    ToolTip = 'Specifies the location code for this shop.';
                    ApplicationArea = All;
                }
                field("Shop Name"; Rec."Shop Name")
                {
                    Caption = 'Shop Name';
                    ToolTip = 'Specifies the display name of the shop.';
                    ApplicationArea = All;
                }
                field("City Code"; Rec."City Code")
                {
                    Caption = 'City Code';
                    ToolTip = 'Specifies the city where this shop is located.';
                    ApplicationArea = All;
                }
                field("Shop Manager"; Rec."Shop Manager")
                {
                    Caption = 'Shop Manager';
                    ToolTip = 'Specifies the name of the shop manager.';
                    ApplicationArea = All;
                }
                field("Opening Date"; Rec."Opening Date")
                {
                    Caption = 'Opening Date';
                    ToolTip = 'Specifies the date the shop opened.';
                    ApplicationArea = All;
                }
            }
            group(CulturalFocus)
            {
                Caption = 'Cultural Focus';
                field("Cultural Focus"; Rec."Cultural Focus")
                {
                    Caption = 'Cultural Focus';
                    ToolTip = 'Specifies the cultural focus of this shop.';
                    ApplicationArea = All;
                }
                field("Primary Item Category"; Rec."Primary Item Category")
                {
                    Caption = 'Primary Item Category';
                    ToolTip = 'Specifies the primary item category sold at this shop.';
                    ApplicationArea = All;
                }
                field("Secondary Item Category"; Rec."Secondary Item Category")
                {
                    Caption = 'Secondary Item Category';
                    ToolTip = 'Specifies the secondary item category sold.';
                    ApplicationArea = All;
                }
            }
            group(Performance)
            {
                Caption = 'Performance';
                field("Average Daily Customers"; Rec."Average Daily Customers")
                {
                    Caption = 'Average Daily Customers';
                    ToolTip = 'Specifies the average number of customers per day.';
                    ApplicationArea = All;
                }
                field("Peak Season"; Rec."Peak Season")
                {
                    Caption = 'Peak Season';
                    ToolTip = 'Specifies the peak sales season for this shop.';
                    ApplicationArea = All;
                }
            }
            group(Portal)
            {
                Caption = 'Portal';
                field("Portal Gateway Code"; Rec."Portal Gateway Code")
                {
                    Caption = 'Portal Gateway Code';
                    ToolTip = 'Specifies the portal gateway serving this shop.';
                    ApplicationArea = All;
                }
            }
            group(AdditionalInfo)
            {
                Caption = 'Additional Information';
                field("Notes"; Rec."Notes")
                {
                    Caption = 'Notes';
                    ToolTip = 'Specifies additional notes about this shop profile.';
                    ApplicationArea = All;
                    MultiLine = true;
                }
            }
        }
    }
}
