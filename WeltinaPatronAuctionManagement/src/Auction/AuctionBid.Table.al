namespace Nubimancy.PatronAuction.Auction;

table 57022 "Auction Bid"
{
    Caption = 'Auction Bid';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for the bid.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(2; "Lot No."; Code[20])
        {
            Caption = 'Lot No.';
            ToolTip = 'Specifies the auction lot this bid is for.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Auction Lot"."Lot No.";
        }
        field(3; "Bidder Contact No."; Code[20])
        {
            Caption = 'Bidder Contact No.';
            ToolTip = 'Specifies the contact number of the bidder.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Contact."No.";
        }
        field(4; "Bidder Name"; Text[100])
        {
            Caption = 'Bidder Name';
            ToolTip = 'Specifies the name of the bidder.';
            ApplicationArea = All;
            FieldClass = FlowField;
            CalcFormula = lookup(Contact.Name where("No." = field("Bidder Contact No.")));
            Editable = false;
        }
        field(5; "Bid Amount"; Decimal)
        {
            Caption = 'Bid Amount';
            ToolTip = 'Specifies the bid amount.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(6; "Bid Date-Time"; DateTime)
        {
            Caption = 'Bid Date-Time';
            ToolTip = 'Specifies the date and time the bid was placed.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(7; "Bid Status"; Enum "Bid Status")
        {
            Caption = 'Bid Status';
            ToolTip = 'Specifies the current status of this bid.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(8; "Previous Bid Entry No."; Integer)
        {
            Caption = 'Previous Bid Entry No.';
            ToolTip = 'Specifies the entry number of the previous high bid.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(LotKey; "Lot No.", "Bid Amount")
        {
        }
    }
}
