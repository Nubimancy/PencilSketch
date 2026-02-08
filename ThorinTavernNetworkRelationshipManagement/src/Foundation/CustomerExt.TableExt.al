namespace Nubimancy.TavernNetwork.Foundation;

using Microsoft.Sales.Customer;

tableextension 63000 Customer-TavernProfile extends Customer
{
    fields
    {
        field(63000; PTEIsTavern; Boolean)
        {
            Caption = 'Is Tavern';
            ToolTip = 'Specifies if this customer is a tavern in the distribution network.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(63001; PTEClienteleDemographics; Text[250])
        {
            Caption = 'Clientele Demographics';
            ToolTip = 'Describes the typical customer base of this tavern (e.g., academics, laborers, travelers).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(63002; PTECulturalContext; Text[250])
        {
            Caption = 'Cultural Context';
            ToolTip = 'Describes the cultural setting and local preferences of the tavern location.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(63003; PTEStorageCapacityBarrels; Decimal)
        {
            Caption = 'Storage Capacity (Barrels)';
            ToolTip = 'The maximum number of barrels the tavern can store at once.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }
        field(63004; PTETapCount; Integer)
        {
            Caption = 'Tap Count';
            ToolTip = 'The number of ale taps available at the tavern.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(63005; PTEPartnershipTier; Enum PartnershipLevel)
        {
            Caption = 'Partnership Tier';
            ToolTip = 'The partnership tier level: Basic, Curated, or Premium.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(63006; AnnualVolume(Barrels); Decimal)
        {
            Caption = 'Annual Volume (Barrels)';
            ToolTip = 'Total barrels delivered to this tavern in the past 12 months.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            Editable = false;
        }
        field(63007; PTESatisfactionRating; Decimal)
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
