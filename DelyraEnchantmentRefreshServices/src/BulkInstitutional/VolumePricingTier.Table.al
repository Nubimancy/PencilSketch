namespace Nubimancy.EnchantRefresh.BulkInstitutional;

table 60015 VolumePricingTier
{
    Caption = 'Volume Pricing Tier';
    DataClassification = CustomerContent;
    DrillDownPageId = VolumePricingTierList;
    LookupPageId = VolumePricingTierList;

    fields
    {
        field(1; TierCode; Code[20])
        {
            Caption = 'Tier Code';
            ToolTip = 'Specifies the unique code identifying this volume pricing tier.';
        }
        field(2; TierName; Text[100])
        {
            Caption = 'Tier Name';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the descriptive name for this pricing tier (e.g., Bronze, Silver, Gold, Platinum).';
        }
        field(10; MinQuantity; Decimal)
        {
            Caption = 'Min. Quantity';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            ToolTip = 'Specifies the minimum order quantity required to qualify for this pricing tier.';
        }
        field(11; MaxQuantity; Decimal)
        {
            Caption = 'Max. Quantity';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            ToolTip = 'Specifies the maximum order quantity covered by this pricing tier. Leave at 0 for unlimited.';
        }
        field(20; DiscountPercent; Decimal)
        {
            Caption = 'Discount %';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MaxValue = 100;
            MinValue = 0;
            ToolTip = 'Specifies the discount percentage applied to orders qualifying for this tier.';
        }
        field(30; Description; Text[250])
        {
            Caption = 'Description';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies additional details about this volume pricing tier.';
        }
    }

    keys
    {
        key(PK; TierCode)
        {
            Clustered = true;
        }
        key(QuantityKey; MinQuantity, MaxQuantity)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; TierCode, TierName, DiscountPercent)
        {
        }
    }

    /// Returns the pricing tier that applies to the given quantity.
    /// Returns false if no matching tier is found.
    procedure FindTierForQuantity(Quantity: Decimal; var MatchedTier: Record VolumePricingTier): Boolean
    var
        Tier: Record VolumePricingTier;
    begin
        Tier.SetFilter(MinQuantity, '<=%1', Quantity);
        Tier.SetFilter(MaxQuantity, '>=%1|=%2', Quantity, 0);
        Tier.SetCurrentKey(MinQuantity);
        if not Tier.FindLast() then
            exit(false);
        MatchedTier := Tier;
        exit(true);
    end;
}
