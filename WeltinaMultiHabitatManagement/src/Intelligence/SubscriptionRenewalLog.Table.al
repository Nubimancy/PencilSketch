namespace Nubimancy.MultiHabitat.Intelligence;

/// <summary>
/// Audit log for every renewal action processed by SubscriptionRenewalEngine.
/// Each entry records the subscription that was renewed, the previous and new renewal
/// dates, the tier at time of renewal, and whether the renewal was processed automatically
/// (by the job-queue entry point) or manually (by a user action on SubscriptionRenewalList).
/// </summary>
table 58026 SubscriptionRenewalLog
{
    Caption = 'Subscription Renewal Log';
    DataClassification = CustomerContent;
    DrillDownPageId = SubscriptionRenewalLogList;
    LookupPageId = SubscriptionRenewalLogList;

    fields
    {
        field(1; RenewalLogNo.; Code[20])
        {
            Caption = 'Renewal Log No.';
            NotBlank = true;
            ToolTip = 'Specifies the unique number identifying this renewal log entry.';
        }
        field(2; SubscriptionNo.; Code[20])
        {
            Caption = 'Subscription No.';
            TableRelation = IntelligenceSubscription.SubscriptionNo.;
            ToolTip = 'Specifies the subscription that was renewed.';
        }
        field(3; ClientNo.; Code[20])
        {
            Caption = 'Client No.';
            FieldClass = FlowField;
            CalcFormula = lookup(IntelligenceSubscription.ClientNo. where(SubscriptionNo. = field(SubscriptionNo.)));
            Editable = false;
            ToolTip = 'Specifies the client holding the renewed subscription.';
        }
        field(10; SubscriptionTierAtRenewal; Enum WeltinaIntelligenceSubscriptionTier)
        {
            Caption = 'Tier at Renewal';
            ToolTip = 'Specifies the subscription tier at the time of renewal.';
        }
        field(20; PreviousRenewalDate; Date)
        {
            Caption = 'Previous Renewal Date';
            Editable = false;
            ToolTip = 'Specifies the renewal date that was in place before this renewal was processed.';
        }
        field(21; NewRenewalDate; Date)
        {
            Caption = 'New Renewal Date';
            Editable = false;
            ToolTip = 'Specifies the renewal date set as a result of this renewal.';
        }
        field(30; RenewalProcessedDateTime; DateTime)
        {
            Caption = 'Processed Date/Time';
            Editable = false;
            ToolTip = 'Specifies the date and time at which this renewal was processed.';
        }
        field(40; ProcessedBy; Code[50])
        {
            Caption = 'Processed By';
            ToolTip = 'Specifies the user ID or system identifier that processed this renewal.';
        }
        field(50; AutomaticRenewal; Boolean)
        {
            Caption = 'Automatic Renewal';
            ToolTip = 'Specifies whether this renewal was processed automatically by the scheduled job queue entry rather than manually by a user.';
        }
        field(60; Notes; Text[250])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies any additional notes recorded at the time of renewal processing.';
        }
    }

    keys
    {
        key(PK; RenewalLogNo.)
        {
            Clustered = true;
        }
        key(SubscriptionKey; SubscriptionNo., RenewalProcessedDateTime)
        {
        }
        key(ProcessedKey; RenewalProcessedDateTime)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; RenewalLogNo., SubscriptionNo., NewRenewalDate, RenewalProcessedDateTime)
        {
        }
        fieldgroup(Brick; RenewalLogNo., SubscriptionNo., PreviousRenewalDate, NewRenewalDate, AutomaticRenewal)
        {
        }
    }
}
