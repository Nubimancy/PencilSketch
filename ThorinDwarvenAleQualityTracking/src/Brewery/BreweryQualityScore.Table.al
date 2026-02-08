namespace Nubimancy.AleQuality.Brewery;

using Nubimancy.AleQuality.Quality;

table 62018 BreweryQualityScore
{
    Caption = 'Brewery Quality Score';
    DataClassification = CustomerContent;

    fields
    {
        field(1; EntryNo.; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for this quality score record.';
            AutoIncrement = true;
        }
        field(2; VendorNo.; Code[20])
        {
            Caption = 'Vendor No.';
            DataClassification = CustomerContent;
            TableRelation = Vendor."No.";
            ToolTip = 'Specifies the brewery vendor for this quality score.';
        }
        field(10; ScoringDate; Date)
        {
            Caption = 'Scoring Date';
            ToolTip = 'Specifies the date this quality score was calculated.';
        }
        field(11; PeriodStartDate; Date)
        {
            Caption = 'Period Start Date';
            ToolTip = 'Specifies the start of the scoring evaluation period.';
        }
        field(12; PeriodEndDate; Date)
        {
            Caption = 'Period End Date';
            ToolTip = 'Specifies the end of the scoring evaluation period.';
        }
        field(20; TotalBatches; Integer)
        {
            Caption = 'Total Batches';
            ToolTip = 'Specifies the total number of batches evaluated in this period.';
            MinValue = 0;
        }
        field(21; PremiumBatches; Integer)
        {
            Caption = 'Premium Batches';
            ToolTip = 'Specifies the count of batches graded as Premium.';
            MinValue = 0;
        }
        field(22; StandardBatches; Integer)
        {
            Caption = 'Standard Batches';
            ToolTip = 'Specifies the count of batches graded as Standard.';
            MinValue = 0;
        }
        field(23; AcceptableBatches; Integer)
        {
            Caption = 'Acceptable Batches';
            ToolTip = 'Specifies the count of batches graded as Acceptable.';
            MinValue = 0;
        }
        field(24; BelowStandardBatches; Integer)
        {
            Caption = 'Below Standard Batches';
            ToolTip = 'Specifies the count of batches graded Below Standard.';
            MinValue = 0;
        }
        field(25; RejectedBatches; Integer)
        {
            Caption = 'Rejected Batches';
            ToolTip = 'Specifies the count of batches that were Rejected.';
            MinValue = 0;
        }
        field(30; QualityTrendScore%; Decimal)
        {
            Caption = 'Quality Trend Score %';
            ToolTip = 'Specifies the weighted quality score percentage (Premium=100%, Standard=80%, Acceptable=65%, BelowStandard=40%, Rejected=0%).';
            MinValue = 0;
            MaxValue = 100;
            DecimalPlaces = 1;
        }
        field(31; CertificationStatus; Text[30])
        {
            Caption = 'Certification Status';
            ToolTip = 'Specifies the brewery certification status (e.g., Certified - High Quality, Under Review, Suspended).';
        }
        field(40; QualityIncidents; Integer)
        {
            Caption = 'Quality Incidents';
            ToolTip = 'Specifies the number of quality incidents during the evaluation period.';
            MinValue = 0;
        }
        field(41; TrendDirection; Text[20])
        {
            Caption = 'Trend Direction';
            ToolTip = 'Specifies whether the quality trend is Improving, Stable, or Declining.';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(VendorKey; "Vendor No.", "Scoring Date")
        {
        }
    }
}
