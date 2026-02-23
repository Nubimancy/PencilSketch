namespace Nubimancy.CaravanFestival.Insurance;

table 52051 CargoInsuranceClaim
{
    Caption = 'Cargo Insurance Claim';
    DataClassification = CustomerContent;
    DrillDownPageId = "Cargo Insurance Claim Card";
    LookupPageId = "Cargo Insurance Claim Card";

    fields
    {
        field(1; ClaimNo; Code[20])
        {
            Caption = 'Claim No.';
            ToolTip = 'Specifies the unique identifier for this insurance claim.';
            DataClassification = CustomerContent;
        }
        field(10; PolicyNo; Code[20])
        {
            Caption = 'Policy No.';
            ToolTip = 'Specifies the insurance policy this claim is filed against.';
            DataClassification = CustomerContent;
            TableRelation = "Cargo Insurance Policy".PolicyNo;
        }
        field(20; IncidentDate; Date)
        {
            Caption = 'Incident Date';
            ToolTip = 'Specifies the date of the incident that caused the claim.';
            DataClassification = CustomerContent;
        }
        field(30; IncidentDescription; Text[500])
        {
            Caption = 'Incident Description';
            ToolTip = 'Specifies a description of the incident that caused the cargo loss or damage.';
            DataClassification = CustomerContent;
        }
        field(40; ClaimedAmount; Decimal)
        {
            Caption = 'Claimed Amount';
            ToolTip = 'Specifies the amount claimed by the policy holder.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 5;
            MinValue = 0;
        }
        field(41; SettledAmount; Decimal)
        {
            Caption = 'Settled Amount';
            ToolTip = 'Specifies the final settlement amount paid to the policy holder.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 5;
            MinValue = 0;
        }
        field(50; Assessor; Text[100])
        {
            Caption = 'Assessor';
            ToolTip = 'Specifies the name of the assessor handling this claim.';
            DataClassification = CustomerContent;
        }
        field(60; ClaimStatus; Enum ClaimStatus)
        {
            Caption = 'Claim Status';
            ToolTip = 'Specifies the current status of this insurance claim.';
            DataClassification = CustomerContent;
        }
        field(70; FiledDate; Date)
        {
            Caption = 'Filed Date';
            ToolTip = 'Specifies the date this claim was filed.';
            DataClassification = CustomerContent;
        }
        field(71; SettledDate; Date)
        {
            Caption = 'Settled Date';
            ToolTip = 'Specifies the date this claim was settled.';
            DataClassification = CustomerContent;
        }
        field(80; RejectionReason; Text[250])
        {
            Caption = 'Rejection Reason';
            ToolTip = 'Specifies the reason for rejection if this claim was rejected.';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; ClaimNo)
        {
            Clustered = true;
        }
        key(PolicyKey; PolicyNo, ClaimStatus)
        {
        }
        key(IncidentKey; IncidentDate)
        {
        }
        key(StatusKey; ClaimStatus, FiledDate)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; ClaimNo, PolicyNo, ClaimedAmount, ClaimStatus)
        {
        }
    }
}
