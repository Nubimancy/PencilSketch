namespace Nubimancy.MultiHabitat.Intelligence;

using Microsoft.Sales.Customer;

/// <summary>
/// Records external clients (Customers) subscribed to creature intelligence data from
/// Weltina's territory network. Each subscription defines the tier of data access,
/// the warden territories covered, and the species groups of interest.
/// IntelligenceReportGenerator uses this table to determine which data to assemble
/// for each report period.
/// </summary>
table 58024 IntelligenceSubscription
{
    Caption = 'Intelligence Subscription';
    DataClassification = CustomerContent;
    DrillDownPageId = IntelligenceSubscriptionList;
    LookupPageId = IntelligenceSubscriptionList;

    fields
    {
        field(1; SubscriptionNo.; Code[20])
        {
            Caption = 'Subscription No.';
            NotBlank = true;
            ToolTip = 'Specifies the unique number identifying this intelligence subscription.';
        }
        field(2; ClientNo.; Code[20])
        {
            Caption = 'Client No.';
            TableRelation = Customer."No.";
            ToolTip = 'Specifies the customer who holds this intelligence subscription.';
        }
        field(3; ClientName; Text[100])
        {
            Caption = 'Client Name';
            FieldClass = FlowField;
            CalcFormula = lookup(Customer.Name where("No." = field(ClientNo.)));
            Editable = false;
            ToolTip = 'Specifies the name of the subscribing customer.';
        }
        field(10; SubscriptionTier; Enum WeltinaIntelligenceSubscriptionTier)
        {
            Caption = 'Subscription Tier';
            ToolTip = 'Specifies the level of intelligence data included in reports for this subscription. Basic provides territory risk summaries; Standard adds species trends and behavioral patterns; Premium adds behavioral log observations and unusual-activity notifications.';
        }
        field(11; Active; Boolean)
        {
            Caption = 'Active';
            InitValue = true;
            ToolTip = 'Specifies whether this subscription is currently active. Inactive subscriptions are excluded from report generation.';
        }
        field(20; CoveredTerritoryCodes; Text[250])
        {
            Caption = 'Covered Territory Codes';
            ToolTip = 'Specifies the warden territory codes (semicolon-separated) included in intelligence reports for this subscription.';
        }
        field(21; CoveredSpeciesCodes; Text[250])
        {
            Caption = 'Covered Species Codes';
            ToolTip = 'Specifies the species codes (semicolon-separated) for which intelligence data is collected and reported.';
        }
        field(30; StartDate; Date)
        {
            Caption = 'Start Date';
            ToolTip = 'Specifies the date on which this subscription became active.';
        }
        field(31; RenewalDate; Date)
        {
            Caption = 'Renewal Date';
            ToolTip = 'Specifies the date on which this subscription is due for renewal. SubscriptionRenewalWorkflow (GAP-053) monitors this field.';
        }
        field(40; ContactName; Text[100])
        {
            Caption = 'Contact Name';
            ToolTip = 'Specifies the primary contact name at the subscribing organisation.';
        }
        field(41; ContactEmail; Text[250])
        {
            Caption = 'Contact Email';
            ToolTip = 'Specifies the email address for report delivery and renewal communications.';
        }
        field(50; Notes; Text[250])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies any additional notes or special instructions for this subscription.';
        }
    }

    keys
    {
        key(PK; SubscriptionNo.)
        {
            Clustered = true;
        }
        key(ClientKey; ClientNo., Active)
        {
        }
        key(TierKey; SubscriptionTier, Active)
        {
        }
        key(RenewalKey; RenewalDate, Active)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; SubscriptionNo., ClientNo., SubscriptionTier, Active)
        {
        }
        fieldgroup(Brick; SubscriptionNo., ClientNo., SubscriptionTier, RenewalDate, Active)
        {
        }
    }
}
