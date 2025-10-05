namespace Nimbus.Manufacturing.Extensions;

using Microsoft.Manufacturing.Document;

tableextension 83001 NIMProductionBOMHeaderExt extends "Production BOM Header"
{
    fields
    {
        field(83000; NIMMagicalSubstitutionAllowed; Boolean)
        {
            Caption = 'Magical Substitution Allowed';
            DataClassification = CustomerContent;
        }
        field(83001; NIMOptimalMoonPhase; Text[30])
        {
            Caption = 'Optimal Moon Phase';
            DataClassification = CustomerContent;
        }
        field(83002; NIMComponentSynergy; Text[100])
        {
            Caption = 'Component Synergy Notes';
            DataClassification = CustomerContent;
        }
        field(83003; NIMMinimumAmbientMagic; Decimal)
        {
            Caption = 'Minimum Ambient Magic Level';
            DataClassification = CustomerContent;
        }
    }
}
