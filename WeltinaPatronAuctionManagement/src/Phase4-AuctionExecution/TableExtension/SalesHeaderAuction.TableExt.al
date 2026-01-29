namespace Nubimancy.PatronAuction.Auction;

tableextension 57020 "Sales Header Auction" extends "Sales Header"
{
    fields
    {
        field(57000; "Auction Lot No."; Code[20])
        {
            Caption = 'Auction Lot No.';
            ToolTip = 'Specifies the auction lot reference for settlement processing.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Auction Lot"."Lot No.";
        }
        field(57001; "Auction Event No."; Code[20])
        {
            Caption = 'Auction Event No.';
            ToolTip = 'Specifies the auction event reference.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Auction Event"."No.";
        }
        field(57002; "Provenance Documented"; Boolean)
        {
            Caption = 'Provenance Documented';
            ToolTip = 'Specifies whether provenance documentation is attached.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(57003; "Settlement Reference"; Text[50])
        {
            Caption = 'Settlement Reference';
            ToolTip = 'Specifies the auction settlement reference number.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }
}
