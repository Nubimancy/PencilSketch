namespace Nubimancy.TavernNetwork.TavernProfile;

tableextension 63000 "Customer Tavern Ext" extends Customer
{
    fields
    {
        field(63000; "Clientele Demographic"; Enum "Clientele Demographic")
        {
            Caption = 'Clientele Demographic';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the primary clientele demographic of this tavern.';
        }
        field(63001; "Cultural Context"; Text[100])
        {
            Caption = 'Cultural Context';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the cultural context of the tavern district or neighborhood.';
        }
        field(63002; "Storage Capacity"; Integer)
        {
            Caption = 'Storage Capacity';
            DataClassification = CustomerContent;
            MinValue = 0;
            ToolTip = 'Specifies the maximum number of barrels the tavern can store.';
        }
        field(63003; "Tap Count"; Integer)
        {
            Caption = 'Tap Count';
            DataClassification = CustomerContent;
            MinValue = 0;
            ToolTip = 'Specifies the number of ale taps available at the tavern.';
        }
        field(63004; "Partnership Level"; Enum "Partnership Level")
        {
            Caption = 'Partnership Level';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the partnership tier level for this tavern (Basic, Curated, or Premium).';
        }
        field(63005; "Tavern Satisfaction Rating"; Decimal)
        {
            Caption = 'Tavern Satisfaction Rating';
            DataClassification = CustomerContent;
            DecimalPlaces = 1;
            MinValue = 0;
            MaxValue = 5;
            ToolTip = 'Specifies the average satisfaction rating for this tavern (0-5 scale).';
        }
        field(63006; "Annual Barrel Volume"; Integer)
        {
            Caption = 'Annual Barrel Volume';
            DataClassification = CustomerContent;
            MinValue = 0;
            ToolTip = 'Specifies the number of barrels delivered to this tavern in the past 12 months.';
        }
        field(63007; "Last Delivery Date"; Date)
        {
            Caption = 'Last Delivery Date';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the date of the most recent ale delivery to this tavern.';
        }
        field(63008; "Partnership Start Date"; Date)
        {
            Caption = 'Partnership Start Date';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the date this tavern entered a partnership with Port & Pour.';
        }
        field(63009; "Is Tavern"; Boolean)
        {
            Caption = 'Is Tavern';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether this customer is a tavern in the distribution network.';
        }
    }
}
