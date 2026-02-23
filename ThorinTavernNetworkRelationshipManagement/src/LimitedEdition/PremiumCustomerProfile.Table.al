namespace Nubimancy.TavernNetwork.LimitedEdition;

using Nubimancy.TavernNetwork.TavernProfile;

/// <summary>
/// Stores premium customer profile data for collectors and exclusive members
/// who receive priority access to limited edition ale allocations. Premium customers
/// are processed before standard waitlist entries when units are assigned.
/// </summary>
table 63013 PremiumCustomerProfile
{
    Caption = 'Premium Customer Profile';
    DataClassification = CustomerContent;
    DrillDownPageId = PremiumCustomerProfileCard;
    LookupPageId = PremiumCustomerProfileCard;

    fields
    {
        field(1; ProfileNo.; Code[20])
        {
            Caption = 'Profile No.';
            NotBlank = true;
            ToolTip = 'Specifies the unique identifier for this premium customer profile.';
        }
        field(2; CustomerNo.; Code[20])
        {
            Caption = 'Customer No.';
            TableRelation = Customer."No.";
            NotBlank = true;
            ToolTip = 'Specifies the customer linked to this premium profile.';

            trigger OnValidate()
            var
                Customer: Record Customer;
            begin
                if Customer.Get(CustomerNo.) then
                    CustomerName := Customer.Name
                else
                    CustomerName := '';
            end;
        }
        field(3; CustomerName; Text[100])
        {
            Caption = 'Customer Name';
            Editable = false;
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the name of the customer (populated automatically from the Customer table).';
        }
        field(10; Tier; Enum PremiumCustomerTier)
        {
            Caption = 'Tier';
            ToolTip = 'Specifies the premium tier: Collector (rare brew enthusiasts) or Exclusive (highest-priority members with dedicated sourcing).';
        }
        field(11; MemberSince; Date)
        {
            Caption = 'Member Since';
            ToolTip = 'Specifies the date this customer joined the premium programme.';
        }
        field(12; AllocationPriorityScore; Integer)
        {
            Caption = 'Allocation Priority Score';
            MinValue = 0;
            MaxValue = 100;
            ToolTip = 'Specifies the numeric priority score used to rank this customer within their tier when processing limited edition allocations. Higher scores are served first. Range: 0-100.';
        }
        field(20; PreferredAleTypes; Text[250])
        {
            Caption = 'Preferred Ale Types';
            ToolTip = 'Specifies a comma-separated list of ale item codes or categories this premium customer prefers for allocation matching.';
        }
        field(21; TotalAllocationsReceived; Integer)
        {
            Caption = 'Total Allocations Received';
            MinValue = 0;
            Editable = false;
            ToolTip = 'Specifies the total number of limited edition allocation units fulfilled for this customer over all time.';
        }
        field(22; LastAllocationDate; Date)
        {
            Caption = 'Last Allocation Date';
            Editable = false;
            ToolTip = 'Specifies the date of the most recent limited edition fulfilment for this customer.';
        }
        field(30; Notes; Text[250])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies any additional notes about this premium customer''s preferences or service requirements.';
        }
        field(31; Active; Boolean)
        {
            Caption = 'Active';
            InitValue = true;
            ToolTip = 'Specifies whether this premium profile is active. Inactive profiles are excluded from priority allocation processing.';
        }
    }

    keys
    {
        key(PK; ProfileNo.)
        {
            Clustered = true;
        }
        key(CustomerKey; CustomerNo.)
        {
        }
        key(TierPriority; Tier, AllocationPriorityScore)
        {
            /// <summary>
            /// Used by AllocationManager to process Exclusive tier first, then Collector,
            /// and within each tier by descending AllocationPriorityScore.
            /// </summary>
        }
        key(ActiveTierPriority; Active, Tier, AllocationPriorityScore)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; ProfileNo., CustomerNo., CustomerName, Tier, AllocationPriorityScore, Active)
        {
        }
    }

    /// <summary>
    /// Returns the effective priority rank for this profile:
    /// Exclusive tier starts at 200, Collector at 100, then adds the AllocationPriorityScore.
    /// This single integer can be used for ordering across tiers.
    /// </summary>
    procedure EffectivePriorityRank(): Integer
    begin
        case Tier of
            Tier::Exclusive:
                exit(200 + AllocationPriorityScore);
            Tier::Collector:
                exit(100 + AllocationPriorityScore);
            else
                exit(AllocationPriorityScore);
        end;
    end;

    var
        DuplicateProfileErr: Label 'A premium customer profile already exists for customer %1.', Comment = '%1 = Customer No.';
}
