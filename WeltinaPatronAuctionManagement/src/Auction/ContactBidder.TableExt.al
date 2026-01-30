namespace Nubimancy.PatronAuction.Auction;

using Nubimancy.PatronAuction.Patronage;

tableextension 57001 "Contact Bidder" extends Contact
{
    fields
    {
        field(57000; "Bidder Registration"; Boolean)
        {
            Caption = 'Bidder Registration';
            ToolTip = 'Specifies whether this contact is registered as an auction bidder.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(57001; "Qualification Status"; Option)
        {
            Caption = 'Qualification Status';
            ToolTip = 'Specifies the bidder qualification status.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            OptionMembers = ' ',Pending,Approved,Blocked;
            OptionCaption = ' ,Pending,Approved,Blocked';
        }
        field(57002; "Qualification Date"; Date)
        {
            Caption = 'Qualification Date';
            ToolTip = 'Specifies the date the bidder was qualified or blocked.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(57003; "Cross-Realm Patron"; Boolean)
        {
            Caption = 'Cross-Realm Patron';
            ToolTip = 'Specifies whether this contact is a cross-realm patron.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(57004; "Origin Realm"; Text[50])
        {
            Caption = 'Origin Realm';
            ToolTip = 'Specifies the origin realm for cross-realm patron coordination.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(57005; "Bidder Notes"; Text[250])
        {
            Caption = 'Bidder Notes';
            ToolTip = 'Specifies notes about the bidder qualification or history.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }
}
