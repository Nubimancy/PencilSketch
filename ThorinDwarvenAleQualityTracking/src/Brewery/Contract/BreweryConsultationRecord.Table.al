namespace Nubimancy.AleQuality.Brewery;

table 62020 BreweryConsultationRecord
{
    Caption = 'Brewery Consultation Record';
    DataClassification = CustomerContent;

    fields
    {
        field(1; ConsultationNo; Code[20])
        {
            Caption = 'Consultation No.';
            NotBlank = true;
            ToolTip = 'Specifies the unique identifier for this brewery consultation record.';
        }
        field(2; BreweryVendorNo; Code[20])
        {
            Caption = 'Brewery Vendor No.';
            DataClassification = CustomerContent;
            TableRelation = Vendor."No.";
            ToolTip = 'Specifies the brewery vendor this consultation was conducted with.';
        }
        field(3; ContractNo; Code[20])
        {
            Caption = 'Contract No.';
            DataClassification = CustomerContent;
            TableRelation = BrewerySourcingContract.ContractNo;
            ToolTip = 'Specifies the sourcing contract this consultation is associated with, if any.';
        }
        field(10; ConsultationDate; Date)
        {
            Caption = 'Consultation Date';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the date on which the consultation took place.';
        }
        field(11; Consultant; Text[100])
        {
            Caption = 'Consultant';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the name of the Caskwarden or Port & Pour representative who conducted the consultation.';
        }
        field(20; Findings; Text[250])
        {
            Caption = 'Findings';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the key findings and observations from the consultation visit.';
        }
        field(21; Recommendations; Text[250])
        {
            Caption = 'Recommendations';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies recommendations made to the brewery based on consultation findings.';
        }
        field(30; FollowUpRequired; Boolean)
        {
            Caption = 'Follow-Up Required';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether a follow-up consultation or action is required.';
        }
        field(31; FollowUpDate; Date)
        {
            Caption = 'Follow-Up Date';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the target date for the follow-up action or consultation.';
        }
        field(40; QualityImpactExpected; Boolean)
        {
            Caption = 'Quality Impact Expected';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether this consultation is expected to result in a measurable quality improvement.';
        }
    }

    keys
    {
        key(PK; ConsultationNo)
        {
            Clustered = true;
        }
        key(VendorKey; BreweryVendorNo, ConsultationDate)
        {
        }
        key(ContractKey; ContractNo, ConsultationDate)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; ConsultationNo, BreweryVendorNo, ConsultationDate, FollowUpRequired)
        {
        }
    }
}
