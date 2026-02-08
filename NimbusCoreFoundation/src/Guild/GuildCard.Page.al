namespace Nubimancy.CoreFoundation.Guild;

page 80011 "Guild Card"
{
    ApplicationArea = All;
    Caption = 'Guild Card';
    PageType = Card;
    AboutTitle = 'About Guild';
    AboutText = 'View and edit detailed information for a guild. Manage guild type, status, location, members, and operational details. Navigate related records using the navigation pane.';
    SourceTable = Guild;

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
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the operational status.';
                }
                field("City Code"; Rec."City Code")
                {
                    ApplicationArea = All;
                }
                field("Country/Region Code"; Rec."Country/Region Code")
                {
                    ApplicationArea = All;
                }
                field("Established Date"; Rec."Established Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when this guild was established.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    MultiLine = true;
                    ToolTip = 'Specifies a description of the guild.';
                }
                field("Active Members"; Rec."Active Members")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of active members.';
                }
            }
            part("Guild Members"; "Guild Member List")
            {
                ApplicationArea = All;
                Caption = 'Members';
                SubPageLink = "Guild Code" = field(Code);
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
