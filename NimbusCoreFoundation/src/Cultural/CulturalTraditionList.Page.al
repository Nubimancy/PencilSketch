namespace Nubimancy.CoreFoundation.Cultural;

page 80022 CulturalTraditionList
{
    ApplicationArea = All;
    Caption = 'Cultural Traditions';
    PageType = List;
    AboutTitle = 'About Cultural Traditions';
    AboutText = 'View and manage cultural fighting traditions. These traditions represent heritage fighting styles from different realms and regions, used in fighter profiles and skill assessments.';
    SourceTable = "Cultural Tradition";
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
                    ToolTip = 'Specifies the code for this cultural tradition.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies a description of this cultural fighting tradition.';
                }
                field("Country/Region Code"; Rec."Country/Region Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the realm this tradition originates from.';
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
