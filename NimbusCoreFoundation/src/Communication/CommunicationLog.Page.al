namespace Nubimancy.CoreFoundation.Communication;

page 80051 "Communication Log"
{
    ApplicationArea = All;
    Caption = 'Communication Log';
    Editable = false;
    PageType = List;
    AboutTitle = 'About Communication Log';
    AboutText = 'View communication history across realms and contacts. Use filters to find messages by date, contact, realm, or protocol. Track cross-business communications and communication patterns.';
    SourceTable = "Interaction Log Entry";
    SourceTableView = sorting("Entry No.") order(descending);
    UsageCategory = History;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the entry number.';
                }
                field(Date; Rec.Date)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date.';
                }
                field("Contact No."; Rec."Contact No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the contact.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the message description.';
                }
                field("Source Realm Code"; Rec."Source Realm Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the source realm.';
                }
                field("Destination Realm Code"; Rec."Destination Realm Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the destination realm.';
                }
                field("Protocol Code"; Rec."Protocol Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the protocol used.';
                }
                field("Cross Business"; Rec."Cross Business")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if cross-business.';
                }
            }
        }
    }
}
