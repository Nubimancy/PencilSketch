namespace Nubimancy.MultiHabitat.Education;

page 58006 "Partnership Management"
{
    ApplicationArea = All;
    Caption = 'Partnership Management';
    PageType = List;
    AboutTitle = 'About Educational Partnerships';
    AboutText = 'Manage institutional partnerships for educational programs, tracking contract terms, visit allowances, curriculum focus, and schedule frequency. Builds relationships with schools and organizations to promote conservation education.';
    SourceTable = "Educational Partnership";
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
                    ToolTip = 'Specifies the partnership code.';
                }
                field("Institution Name"; Rec."Institution Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the institution name.';
                }
                field("Contact Name"; Rec."Contact Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the contact name.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the partnership status.';
                }
                field("Contract Start Date"; Rec."Contract Start Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the contract start date.';
                }
                field("Contract End Date"; Rec."Contract End Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the contract end date.';
                }
                field("Max. Visits Per Year"; Rec."Max. Visits Per Year")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum visits per year.';
                }
                field("Visits Used"; Rec."Visits Used")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies visits used in the current period.';
                }
                field("Curriculum Focus"; Rec."Curriculum Focus")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the curriculum focus.';
                }
                field("Schedule Frequency"; Rec."Schedule Frequency")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the schedule frequency.';
                }
                field("City Code"; Rec."City Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the institution city.';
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
