namespace Nubimancy.CoreFoundation.Guild;

page 80010 "Guild List"
{
    ApplicationArea = All;
    Caption = 'Guilds';
    CardPageId = "Guild Card";
    Editable = false;
    PageType = List;
    SourceTable = Guild;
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
                    ToolTip = 'Specifies the unique code for this guild.';
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the guild.';
                }
                field("Guild Type"; Rec."Guild Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of guild.';
                }
                field("City Code"; Rec."City Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the city where this guild is headquartered.';
                }
                field("Active Members"; Rec."Active Members")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of active members.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the operational status.';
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
