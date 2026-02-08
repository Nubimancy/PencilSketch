namespace Nubimancy.TavernNetwork.PartnershipTier;

using Nubimancy.TavernNetwork.TavernProfile;

table 63002 PartnershipTier
{
    Caption = 'Partnership Tier';
    DataClassification = CustomerContent;
    DrillDownPageId = "Partnership Tier Setup";
    LookupPageId = "Partnership Tier Setup";

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            NotBlank = true;
            ToolTip = 'Specifies the unique code for this partnership tier.';
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the description of this partnership tier.';
        }
        field(3; PartnershipLevel; Enum "Partnership Level")
        {
            Caption = 'Partnership Level';
            ToolTip = 'Specifies the partnership level (Basic, Curated, or Premium).';
        }
        field(10; Min.AnnualBarrels; Integer)
        {
            Caption = 'Min. Annual Barrels';
            MinValue = 0;
            ToolTip = 'Specifies the minimum annual barrel volume required for this tier (Basic: 0, Curated: 51, Premium: 201).';
        }
        field(11; Max.AnnualBarrels; Integer)
        {
            Caption = 'Max. Annual Barrels';
            MinValue = 0;
            ToolTip = 'Specifies the maximum annual barrel volume for this tier (Basic: 50, Curated: 200, Premium: unlimited).';
        }
        field(12; Min.PaymentOn-TimePct.; Decimal)
        {
            Caption = 'Min. Payment On-Time %';
            DecimalPlaces = 1;
            MinValue = 0;
            MaxValue = 100;
            ToolTip = 'Specifies the minimum on-time payment percentage required for this tier.';
        }
        field(13; Min.SatisfactionRating; Decimal)
        {
            Caption = 'Min. Satisfaction Rating';
            DecimalPlaces = 1;
            MinValue = 0;
            MaxValue = 5;
            ToolTip = 'Specifies the minimum satisfaction rating required for this tier.';
        }
        field(20; DeliveryPriority; Integer)
        {
            Caption = 'Delivery Priority';
            MinValue = 0;
            ToolTip = 'Specifies the delivery priority level for this tier (lower number = higher priority).';
        }
        field(21; ExclusiveAleAccess; Boolean)
        {
            Caption = 'Exclusive Ale Access';
            ToolTip = 'Specifies whether taverns in this tier have access to exclusive ales.';
        }
        field(22; EventInvitations; Boolean)
        {
            Caption = 'Event Invitations';
            ToolTip = 'Specifies whether taverns in this tier receive event invitations.';
        }
        field(23; PromotionalSupport; Boolean)
        {
            Caption = 'Promotional Support';
            ToolTip = 'Specifies whether taverns in this tier receive promotional support materials.';
        }
        field(24; CuratedSelectionService; Boolean)
        {
            Caption = 'Curated Selection Service';
            ToolTip = 'Specifies whether taverns in this tier receive ale curation recommendations.';
        }
        field(30; DiscountPercentage; Decimal)
        {
            Caption = 'Discount Percentage';
            DecimalPlaces = 2;
            MinValue = 0;
            MaxValue = 100;
            ToolTip = 'Specifies the discount percentage for taverns in this tier.';
        }
        field(31; GracePeriodDays; Integer)
        {
            Caption = 'Grace Period Days';
            MinValue = 0;
            ToolTip = 'Specifies the number of grace period days before tier demotion for underperformance.';
        }
    }

    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
        key(LevelKey; "Partnership Level")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Code", Description, "Partnership Level")
        {
        }
    }
}
