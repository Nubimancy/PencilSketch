namespace Nubimancy.ArcaneScroll.Scrying;

table 51004 ScryingUpdateLog
{
    Caption = 'Scrying Update Log';
    DataClassification = CustomerContent;

    fields
    {
        field(1; EntryNo; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the entry number for this scrying update log.';
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(2; ScryingDate; Date)
        {
            Caption = 'Scrying Date';
            ToolTip = 'Specifies the date the scrying update was performed.';
            DataClassification = CustomerContent;
        }
        field(3; ScryingTime; Time)
        {
            Caption = 'Scrying Time';
            ToolTip = 'Specifies the time the scrying update was performed.';
            DataClassification = CustomerContent;
        }
        field(4; ServiceProviderCode; Code[20])
        {
            Caption = 'Service Provider Code';
            ToolTip = 'Specifies the scrying service provider that performed this update.';
            DataClassification = CustomerContent;
            TableRelation = "Scrying Service Provider".Code;
        }
        field(5; LocationCode; Code[10])
        {
            Caption = 'Location Code';
            ToolTip = 'Specifies the location that was scried.';
            DataClassification = CustomerContent;
            TableRelation = Location.Code;
        }
        field(6; ItemNo.; Code[20])
        {
            Caption = 'Item No.';
            ToolTip = 'Specifies the item that was scried.';
            DataClassification = CustomerContent;
            TableRelation = Item."No.";
        }
        field(7; SystemQuantity; Decimal)
        {
            Caption = 'System Quantity';
            ToolTip = 'Specifies the quantity recorded in the system before the scrying update.';
            DataClassification = CustomerContent;
        }
        field(8; ScriedQuantity; Decimal)
        {
            Caption = 'Scried Quantity';
            ToolTip = 'Specifies the actual quantity detected by scrying.';
            DataClassification = CustomerContent;
        }
        field(9; "Discrepancy"; Decimal)
        {
            Caption = 'Discrepancy';
            ToolTip = 'Specifies the difference between system and scried quantities.';
            DataClassification = CustomerContent;
        }
        field(10; AccuracyRating; Enum "Scrying Accuracy")
        {
            Caption = 'Accuracy Rating';
            ToolTip = 'Specifies the accuracy rating of the provider at the time of scrying.';
            DataClassification = CustomerContent;
        }
        field(11; UpdateStatus; Enum "Scrying Update Status")
        {
            Caption = 'Update Status';
            ToolTip = 'Specifies the processing status of this scrying update.';
            DataClassification = CustomerContent;
        }
        field(12; ReviewedBy; Code[50])
        {
            Caption = 'Reviewed By';
            ToolTip = 'Specifies the user who reviewed this update for manual approval.';
            DataClassification = CustomerContent;
        }
        field(13; ReviewDate; Date)
        {
            Caption = 'Review Date';
            ToolTip = 'Specifies the date the manual review was completed.';
            DataClassification = CustomerContent;
        }
        field(14; AdjustmentPosted; Boolean)
        {
            Caption = 'Adjustment Posted';
            ToolTip = 'Specifies whether the inventory adjustment has been posted.';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; EntryNo)
        {
            Clustered = true;
        }
        key(LocationItem; "Location Code", "Item No.") { }
        key(Status; "Update Status") { }
        key(ScryingDate; "Scrying Date") { }
    }
}
