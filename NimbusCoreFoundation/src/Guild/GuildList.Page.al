namespace Nubimancy.CoreFoundation.Guild;

page 80010 "Guild List"
{
    ApplicationArea = All;
    Caption = 'Guilds';
    CardPageId = "Guild Card";
    Editable = false;
    PageType = List;
    AboutTitle = 'About Guilds';
    AboutText = 'View and manage guilds across realms. Use filters to find guilds by type, city, status, or member count and drill down for detailed information.';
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
                }
                field("Guild Type"; Rec."Guild Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of guild.';
                }
                field("City Code"; Rec."City Code")
                {
                    ApplicationArea = All;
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
