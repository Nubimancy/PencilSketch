namespace Nubimancy.EnchantRefresh.HazardousMaterials;

using Nubimancy.EnchantRefresh.Material;

tableextension 60006 MaterialPotencyRecordDangerExt extends MaterialPotencyRecord
{
    fields
    {
        field(80; PTEDangerousMaterialClass; Enum DangerousMaterialClass)
        {
            Caption = 'Dangerous Material Class';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the danger classification for this material. Volatile and above require specialist enchanter certification before use in a refresh order.';
        }
    }
}
