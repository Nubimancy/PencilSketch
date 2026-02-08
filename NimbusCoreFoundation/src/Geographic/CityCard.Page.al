namespace Nubimancy.CoreFoundation.Geographic;

page 80002 "City Card"
{
    ApplicationArea = All;
    Caption = 'City Card';
    PageType = Card;
    AboutTitle = 'About City';
    AboutText = 'View and edit detailed information for a city. Configure general settings, climate and geography, trade hub status, and specializations. Navigate related records using the navigation pane.';
    SourceTable = City;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Code"; Rec."Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique code for this city.';
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                }
                field("Country/Region Code"; Rec."Country/Region Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the realm this city belongs to.';
                }
                field(Population; Rec.Population)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the population of the city.';
                }
                field("Established Date"; Rec."Established Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date the city was founded.';
                }
            }
            group("Climate & Geography")
            {
                Caption = 'Climate & Geography';

                field("Climate Zone"; Rec."Climate Zone")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the local climate zone override. If blank, the realm climate zone is inherited.';
                }
                field(Latitude; Rec.Latitude)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the latitude coordinate.';
                }
                field(Longitude; Rec.Longitude)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the longitude coordinate.';
                }
            }
            group(Trade)
            {
                Caption = 'Trade';

                field("Trade Hub"; Rec."Trade Hub")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this city is a major trade hub.';
                }
                field("Portal Gateway"; Rec."Portal Gateway")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this city has portal gateway infrastructure.';
                }
                field("Import Specialization"; Rec."Import Specialization")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the goods this city specializes in importing.';
                }
                field("Export Specialization"; Rec."Export Specialization")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the goods this city specializes in exporting.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Notes; Notes)
            {
                ApplicationArea = All;
            }
            systempart(Links; Links)
            {
                ApplicationArea = All;
            }
        }
    }
}
