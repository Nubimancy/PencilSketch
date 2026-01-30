namespace Nubimancy.TavernNetwork.Foundation;

using Microsoft.Sales.Customer;

tableextension 63000 "Customer - Tavern Profile" extends Customer
{
    fields
    {
        field(63000; "Is Tavern"; Boolean)
        {
            Caption = 'Is Tavern';
            ToolTip = 'Specifies if this customer is a tavern in the distribution network.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(63001; "Clientele Demographics"; Text[250])
        {
            Caption = 'Clientele Demographics';
            ToolTip = 'Describes the typical customer base of this tavern (e.g., academics, laborers, travelers).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(63002; "Cultural Context"; Text[250])
        {
            Caption = 'Cultural Context';
            ToolTip = 'Describes the cultural setting and local preferences of the tavern location.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(63003; "Storage Capacity Barrels"; Decimal)
        {
            Caption = 'Storage Capacity (Barrels)';
            ToolTip = 'The maximum number of barrels the tavern can store at once.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }
        field(63004; "Tap Count"; Integer)
        {
            Caption = 'Tap Count';
            ToolTip = 'The number of ale taps available at the tavern.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(63005; "Partnership Tier"; Enum PartnershipLevel)
        {
            Caption = 'Partnership Tier';
            ToolTip = 'The partnership tier level: Basic, Curated, or Premium.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(63006; "Annual Volume (Barrels)"; Decimal)
        {
            Caption = 'Annual Volume (Barrels)';
            ToolTip = 'Total barrels delivered to this tavern in the past 12 months.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            Editable = false;
        }
        field(63007; "Satisfaction Rating"; Decimal)
        {
            Caption = 'Satisfaction Rating';
            ToolTip = 'Average satisfaction rating from tavern feedback (0-5 scale).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            Editable = false;
        }
    }
}
