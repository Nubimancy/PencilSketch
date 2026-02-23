namespace Nubimancy.AleQuality.Brewery;

using Nubimancy.AleQuality.Quality;

table 62019 BrewerySourcingContract
{
    Caption = 'Brewery Sourcing Contract';
    DataClassification = CustomerContent;
    DrillDownPageId = BrewerySourcingContractList;
    LookupPageId = BrewerySourcingContractList;

    fields
    {
        field(1; ContractNo; Code[20])
        {
            Caption = 'Contract No.';
            NotBlank = true;
            ToolTip = 'Specifies the unique identifier for this brewery sourcing contract.';
        }
        field(2; BreweryVendorNo; Code[20])
        {
            Caption = 'Brewery Vendor No.';
            DataClassification = CustomerContent;
            TableRelation = Vendor."No.";
            ToolTip = 'Specifies the brewery vendor covered by this sourcing contract.';
        }
        field(3; BreweryVendorName; Text[100])
        {
            Caption = 'Brewery Vendor Name';
            CalcFormula = lookup(Vendor.Name where("No." = field(BreweryVendorNo)));
            FieldClass = FlowField;
            Editable = false;
            ToolTip = 'Specifies the name of the brewery vendor.';
        }
        field(10; ContractType; Enum BrewerySourcingContractType)
        {
            Caption = 'Contract Type';
            ToolTip = 'Specifies the type of sourcing agreement with this brewery.';
        }
        field(11; QualityStandardCode; Code[20])
        {
            Caption = 'Quality Standard Code';
            DataClassification = CustomerContent;
            TableRelation = "Quality Checkpoint".Code;
            ToolTip = 'Specifies the quality standard checkpoint this contract is evaluated against.';
        }
        field(20; MinVolumeCommitment; Decimal)
        {
            Caption = 'Min Volume Commitment';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
            ToolTip = 'Specifies the minimum volume (in barrels) committed per period under this contract.';
        }
        field(21; ExclusivityFlag; Boolean)
        {
            Caption = 'Exclusivity';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether this contract includes an exclusivity arrangement for the covered ale categories.';
        }
        field(30; ContractStart; Date)
        {
            Caption = 'Contract Start';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the date on which this sourcing contract becomes effective.';
        }
        field(31; ContractEnd; Date)
        {
            Caption = 'Contract End';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the date on which this sourcing contract expires.';
        }
        field(40; Status; Enum BrewerySourcingContractStatus)
        {
            Caption = 'Status';
            ToolTip = 'Specifies the current status of this sourcing contract.';
        }
        field(50; Notes; Text[250])
        {
            Caption = 'Notes';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies any additional notes or terms related to this sourcing contract.';
        }
    }

    keys
    {
        key(PK; ContractNo)
        {
            Clustered = true;
        }
        key(VendorKey; BreweryVendorNo, Status)
        {
        }
        key(DateKey; ContractStart, ContractEnd)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; ContractNo, BreweryVendorNo, ContractType, Status)
        {
        }
        fieldgroup(Brick; ContractNo, ContractType, Status, ContractEnd)
        {
        }
    }
}
