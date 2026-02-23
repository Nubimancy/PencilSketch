namespace Nubimancy.CaravanFestival.Insurance;

table 52050 CargoInsurancePolicy
{
    Caption = 'Cargo Insurance Policy';
    DataClassification = CustomerContent;
    DrillDownPageId = "Cargo Insurance Policy Card";
    LookupPageId = "Cargo Insurance Policy Card";

    fields
    {
        field(1; PolicyNo; Code[20])
        {
            Caption = 'Policy No.';
            ToolTip = 'Specifies the unique identifier for this cargo insurance policy.';
            DataClassification = CustomerContent;
        }
        field(10; ShipmentNo; Code[20])
        {
            Caption = 'Shipment No.';
            ToolTip = 'Specifies the shipment number this policy covers.';
            DataClassification = CustomerContent;
        }
        field(20; CustomerNo; Code[20])
        {
            Caption = 'Customer No.';
            ToolTip = 'Specifies the customer (policy holder) for this insurance policy.';
            DataClassification = CustomerContent;
            TableRelation = Customer."No.";
        }
        field(30; CoverageAmount; Decimal)
        {
            Caption = 'Coverage Amount';
            ToolTip = 'Specifies the maximum amount covered by this policy.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 5;
            MinValue = 0;
        }
        field(31; Premium; Decimal)
        {
            Caption = 'Premium';
            ToolTip = 'Specifies the premium charged for this insurance policy.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 5;
            MinValue = 0;
        }
        field(40; PolicyStart; Date)
        {
            Caption = 'Policy Start';
            ToolTip = 'Specifies the date from which coverage begins.';
            DataClassification = CustomerContent;
        }
        field(41; PolicyEnd; Date)
        {
            Caption = 'Policy End';
            ToolTip = 'Specifies the date on which coverage ends.';
            DataClassification = CustomerContent;
        }
        field(50; Status; Code[20])
        {
            Caption = 'Status';
            ToolTip = 'Specifies the current status of the policy (Active, Expired, Cancelled, Claimed).';
            DataClassification = CustomerContent;
        }
        field(60; Notes; Text[500])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies any additional notes about this insurance policy.';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; PolicyNo)
        {
            Clustered = true;
        }
        key(ShipmentKey; ShipmentNo)
        {
        }
        key(CustomerKey; CustomerNo, PolicyStart)
        {
        }
        key(StatusKey; Status, PolicyEnd)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; PolicyNo, ShipmentNo, CoverageAmount, Status)
        {
        }
    }
}
