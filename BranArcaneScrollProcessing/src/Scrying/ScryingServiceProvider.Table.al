namespace Nubimancy.ArcaneScroll.Scrying;

table 51003 "Scrying Service Provider"
{
    Caption = 'Scrying Service Provider';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            ToolTip = 'Specifies the unique code for the scrying service provider.';
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(2; "Name"; Text[100])
        {
            Caption = 'Name';
            ToolTip = 'Specifies the name of the scrying service provider.';
            DataClassification = CustomerContent;
        }
        field(3; "Accuracy Rating"; Enum "Scrying Accuracy")
        {
            Caption = 'Accuracy Rating';
            ToolTip = 'Specifies the accuracy rating of this scrying service provider.';
            DataClassification = CustomerContent;
        }
        field(4; "Accuracy Percentage"; Decimal)
        {
            Caption = 'Accuracy Percentage';
            ToolTip = 'Specifies the measured accuracy percentage of this provider. High >= 95%, Medium >= 80%, Low < 80%.';
            DataClassification = CustomerContent;
            MinValue = 0;
            MaxValue = 100;
        }
        field(5; "Scrying Frequency Days"; Integer)
        {
            Caption = 'Scrying Frequency (Days)';
            ToolTip = 'Specifies how frequently this provider performs scrying updates in days.';
            DataClassification = CustomerContent;
        }
        field(6; "Last Scrying Date"; Date)
        {
            Caption = 'Last Scrying Date';
            ToolTip = 'Specifies the date of the last scrying update from this provider.';
            DataClassification = CustomerContent;
        }
        field(7; "Next Scheduled Date"; Date)
        {
            Caption = 'Next Scheduled Date';
            ToolTip = 'Specifies the next scheduled scrying date for this provider.';
            DataClassification = CustomerContent;
        }
        field(8; "Contact Name"; Text[100])
        {
            Caption = 'Contact Name';
            ToolTip = 'Specifies the contact name for this scrying service provider.';
            DataClassification = CustomerContent;
        }
        field(9; "Enabled"; Boolean)
        {
            Caption = 'Enabled';
            ToolTip = 'Specifies whether this scrying service provider is active.';
            DataClassification = CustomerContent;
            InitValue = true;
        }
        field(10; "Total Scryings Performed"; Integer)
        {
            Caption = 'Total Scryings Performed';
            ToolTip = 'Specifies the total number of scrying updates performed by this provider.';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
        key(AccuracyRating; "Accuracy Rating") { }
    }
}
