namespace Nubimancy.PortalShop.Optimization;

page 61008 "Shop Profile Card"
{
    Caption = 'Shop Profile Card';
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "Shop Profile";
    AboutTitle = 'Manage shop profiles';
    AboutText = 'Configure shop location profiles with cultural focus, primary item categories, customer demographics, and portal gateway connections. Track performance metrics and seasonal patterns for each shop.';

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
                    ApplicationArea = All;
                }
                field("City Code"; Rec."City Code")
                {
                    Caption = 'City Code';
                    ApplicationArea = All;
                }
                field("Shop Manager"; Rec."Shop Manager")
                {
                    Caption = 'Shop Manager';
                    ApplicationArea = All;
                }
                field("Opening Date"; Rec."Opening Date")
                {
                    Caption = 'Opening Date';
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
                    ApplicationArea = All;
                }
                field("Peak Season"; Rec."Peak Season")
                {
                    Caption = 'Peak Season';
                    ApplicationArea = All;
                }
            }
            group(Portal)
            {
                Caption = 'Portal';
                field("Portal Gateway Code"; Rec."Portal Gateway Code")
                {
                    Caption = 'Portal Gateway Code';
                    ApplicationArea = All;
                }
            }
            group(AdditionalInfo)
            {
                Caption = 'Additional Information';
                field("Notes"; Rec."Notes")
                {
                    Caption = 'Notes';
                    ApplicationArea = All;
                    MultiLine = true;
                }
            }
        }
    }
}
