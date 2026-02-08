namespace Nubimancy.EnchantRefresh.Integration;

using Nubimancy.EnchantRefresh.CoreModel;

tableextension 60005 BOMLineEnchantmentExt extends "Production BOM Line"
{
    fields
    {
        field(60000; PTEPotencyDate; Date)
        {
            Caption = 'Potency Date';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the date until which this BOM component retains full potency.';
        }
        field(60001; PTEDimensionalStability; Option)
        {
            Caption = 'Dimensional Stability';
            DataClassification = CustomerContent;
            OptionCaption = 'Stable,Sensitive,Volatile';
            OptionMembers = Stable,Sensitive,Volatile;
            ToolTip = 'Specifies the dimensional stability classification of this BOM component.';
        }
        field(60002; PTEProvenanceEntryNo; Integer)
        {
            Caption = 'Provenance Entry No.';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the linked provenance record for source tracking of this component.';
        }
    }
}
