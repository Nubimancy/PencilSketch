namespace Nubimancy.PortalShop.Optimization;

table 61006 "Shop Profile"
{
    Caption = 'Shop Profile';
    DataClassification = CustomerContent;
    LookupPageId = "Shop Profile Card";

    fields
    {
        field(1; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            ToolTip = 'Specifies the location code for this shop profile.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Location;
        }
        field(2; "Shop Name"; Text[100])
        {
            Caption = 'Shop Name';
            ToolTip = 'Specifies the display name of the shop.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(3; "Cultural Focus"; Text[100])
        {
            Caption = 'Cultural Focus';
            ToolTip = 'Specifies the cultural focus or theme of this shop location.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(4; "City Code"; Code[20])
        {
            Caption = 'City Code';
            ToolTip = 'Specifies the city where this shop is located.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(5; "Shop Manager"; Text[100])
        {
            Caption = 'Shop Manager';
            ToolTip = 'Specifies the name of the shop manager.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(6; "Opening Date"; Date)
        {
            Caption = 'Opening Date';
            ToolTip = 'Specifies the date the shop opened.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(7; "Primary Item Category"; Code[20])
        {
            Caption = 'Primary Item Category';
            ToolTip = 'Specifies the primary item category sold at this shop.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Item Category";
        }
        field(8; "Secondary Item Category"; Code[20])
        {
            Caption = 'Secondary Item Category';
            ToolTip = 'Specifies the secondary item category sold at this shop.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Item Category";
        }
        field(9; "Average Daily Customers"; Integer)
        {
            Caption = 'Average Daily Customers';
            ToolTip = 'Specifies the average number of customers per day.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(10; "Peak Season"; Text[50])
        {
            Caption = 'Peak Season';
            ToolTip = 'Specifies the peak sales season for this shop.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(11; "Portal Gateway Code"; Code[20])
        {
            Caption = 'Portal Gateway Code';
            ToolTip = 'Specifies the portal gateway serving this shop.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(12; "Notes"; Text[500])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies additional notes about this shop profile.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Location Code")
        {
            Clustered = true;
        }
        key(City; "City Code")
        {
        }
    }
}
