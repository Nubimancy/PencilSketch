namespace Nubimancy.PatronAuction.Sustainability;

table 57010 HarvestingQuota
{
    Caption = 'Harvesting Quota';
    DataClassification = CustomerContent;

    fields
    {
        field(1; EntryNo.; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for the quota.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(2; SpeciesCode; Code[20])
        {
            Caption = 'Species Code';
            ToolTip = 'Specifies the species for which the quota applies.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(3; SpeciesName; Text[100])
        {
            Caption = 'Species Name';
            ToolTip = 'Specifies the name of the species.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(4; ComponentType; Text[50])
        {
            Caption = 'Component Type';
            ToolTip = 'Specifies the type of component harvested (e.g., feathers, talons).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(5; PeriodStartDate; Date)
        {
            Caption = 'Period Start Date';
            ToolTip = 'Specifies the start date of the quota period.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(6; PeriodEndDate; Date)
        {
            Caption = 'Period End Date';
            ToolTip = 'Specifies the end date of the quota period.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(7; QuotaLimit; Decimal)
        {
            Caption = 'Quota Limit';
            ToolTip = 'Specifies the maximum quantity allowed for harvesting in this period.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(8; QuantityHarvested; Decimal)
        {
            Caption = 'Quantity Harvested';
            ToolTip = 'Specifies the total quantity harvested in this period.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(9; QuotaStatus; Enum "Quota Status")
        {
            Caption = 'Quota Status';
            ToolTip = 'Specifies the current quota usage status.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(10; AdjustmentReason; Text[250])
        {
            Caption = 'Adjustment Reason';
            ToolTip = 'Specifies the reason for any quota adjustment.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(11; OriginalLimit; Decimal)
        {
            Caption = 'Original Limit';
            ToolTip = 'Specifies the original quota limit before any adjustments.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(12; ConservationPriority; Option)
        {
            Caption = 'Conservation Priority';
            ToolTip = 'Specifies the conservation priority level of this species.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            OptionMembers = ' ',Low,Moderate,High,Critical,Endangered;
            OptionCaption = ' ,Low,Moderate,High,Critical,Endangered';
        }
        field(13; "Prohibited"; Boolean)
        {
            Caption = 'Prohibited';
            ToolTip = 'Specifies whether harvesting is completely prohibited for this species.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(SpeciesPeriod; "Species Code", "Component Type", "Period Start Date")
        {
        }
    }
}
