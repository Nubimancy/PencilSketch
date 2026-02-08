namespace Nubimancy.CoreFoundation.Geographic;

page 80001 "City List"
{
    ApplicationArea = All;
    Caption = 'Cities';
    CardPageId = "City Card";
    Editable = false;
    PageType = List;
    AboutTitle = 'About Cities';
    AboutText = 'View and manage cities across realms. Use filters to find cities by realm, climate zone, trade hub status, or portal gateway infrastructure and drill down for details.';
    SourceTable = City;
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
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
                field("Climate Zone"; Rec."Climate Zone")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the local climate zone override for this city.';
                }
                field(Population; Rec.Population)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the population of the city.';
                }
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
            }
        }
        area(FactBoxes)
        {
            systempart(Notes; Notes)
            {
                ApplicationArea = All;
            }
        }
    }
}
