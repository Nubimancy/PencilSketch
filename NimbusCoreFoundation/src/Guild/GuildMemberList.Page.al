namespace Nubimancy.CoreFoundation.Guild;

page 80012 "Guild Member List"
{
    ApplicationArea = All;
    Caption = 'Guild Members';
    PageType = ListPart;
    SourceTable = "Guild Member";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Member No."; Rec."Member No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the member identifier.';
                }
                field("Member Name"; Rec."Member Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the member name.';
                }
                field("Role"; Rec."Role")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the role within the guild.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the membership status.';
                }
                field("Join Date"; Rec."Join Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when this member joined.';
                }
                field("Resource No."; Rec."Resource No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the linked BC Resource.';
                }
            }
        }
    }
}
