namespace Nubimancy.PatronAuction.Patronage;

/// <summary>
/// Records a periodic impact report delivered to a patron for a specific named enclosure sponsorship.
/// Each report covers a defined period and tracks whether the report has been delivered to the patron.
/// This is distinct from the general ImpactReport (57030) which aggregates outcomes across all of a patron's
/// conservation contributions; SponsorshipImpactReport is scoped to a single enclosure sponsorship.
/// </summary>
table 57042 SponsorshipImpactReport
{
    Caption = 'Sponsorship Impact Report';
    DataClassification = CustomerContent;

    fields
    {
        field(1; ReportNo; Code[20])
        {
            Caption = 'Report No.';
            ToolTip = 'Specifies the unique identifier for this sponsorship impact report.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(2; SponsorshipNo; Code[20])
        {
            Caption = 'Sponsorship No.';
            ToolTip = 'Specifies the named enclosure sponsorship this report relates to.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = NamedEnclosureSponsorship.SponsorshipNo;
        }
        field(3; ReportDate; Date)
        {
            Caption = 'Report Date';
            ToolTip = 'Specifies the date on which this report was generated.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(4; PeriodStart; Date)
        {
            Caption = 'Period Start';
            ToolTip = 'Specifies the beginning of the reporting period covered by this report.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(5; PeriodEnd; Date)
        {
            Caption = 'Period End';
            ToolTip = 'Specifies the end of the reporting period covered by this report.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(6; Summary; Text[250])
        {
            Caption = 'Summary';
            ToolTip = 'Specifies a narrative summary of conservation outcomes during the period (e.g., population growth, breeding events, habitat improvements).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(7; DeliveredToPatron; Boolean)
        {
            Caption = 'Delivered To Patron';
            ToolTip = 'Specifies whether this report has been delivered to the patron.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(8; DeliveredDate; Date)
        {
            Caption = 'Delivered Date';
            ToolTip = 'Specifies the date on which the report was delivered to the patron.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; ReportNo)
        {
            Clustered = true;
        }
        key(SponsorshipKey; SponsorshipNo, PeriodStart)
        {
        }
        key(DeliveryKey; DeliveredToPatron, ReportDate)
        {
        }
    }
}
