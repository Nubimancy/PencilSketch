namespace Nubimancy.EnchantRefresh.Integration;

using Nubimancy.EnchantRefresh.CoreModel;
using Delyra.EnchantmentRefresh;

tableextension 60004 ItemEnchantmentExt extends Item
{
    fields
    {
        field(60000; PTEEnchantmentTypeCode; Code[20])
        {
            Caption = 'Enchantment Type Code';
            DataClassification = CustomerContent;
            TableRelation = EnchantmentType.Code;
            ToolTip = 'Specifies the enchantment type applied to this item.';
        }
        field(60001; PTELastRefreshDate; Date)
        {
            Caption = 'Last Refresh Date';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the date of the most recent enchantment refresh for this item.';
        }
        field(60002; PTEDegradationStatus; Enum DegradationLevel)
        {
            Caption = 'Degradation Status';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the current degradation status of the enchantment on this item.';
        }
        field(60003; PTEBasePotencyPct; Decimal)
        {
            Caption = 'Base Potency %';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
            MaxValue = 100;
            ToolTip = 'Specifies the base potency percentage of enchantment materials for this item.';

            trigger OnValidate()
            var
                IntEvents: Codeunit IntegrationEvents;
                IsHandled: Boolean;
            begin
                IntEvents.OnBeforeValidateBasePotency(Rec."No.", Rec.PTEBasePotencyPct, IsHandled);
                if IsHandled then
                    exit;

                // Range validation already handled by MinValue/MaxValue

                IntEvents.OnAfterValidateBasePotency(Rec."No.", Rec.PTEBasePotencyPct);
            end;
        }
    }
}
