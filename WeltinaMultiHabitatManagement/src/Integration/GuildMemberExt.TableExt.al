namespace Nubimancy.MultiHabitat.Integration;

using Nubimancy.CoreFoundation.Guild;
using Nubimancy.MultiHabitat.Warden;

tableextension 58001 "Guild Member Ext." extends "Guild Member"
{
    fields
    {
        field(58000; "Warden Territory Code"; Code[20])
        {
            Caption = 'Warden Territory Code';
            DataClassification = CustomerContent;
            TableRelation = "Warden Territory".Code;
            ToolTip = 'Specifies the Warden territory this guild member is assigned to.';
        }
        field(58001; "Species Expertise"; Text[250])
        {
            Caption = 'Species Expertise';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the species this Warden has expertise handling.';
        }
        field(58002; "Warden Certifications"; Text[250])
        {
            Caption = 'Warden Certifications';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the Warden certifications held (e.g., Arctic Survival, Ice Drake Handling).';
        }
        field(58003; "Is Warden"; Boolean)
        {
            Caption = 'Is Warden';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether this guild member is a registered Warden.';
        }
        field(58004; "Warden Success Rate (%)"; Decimal)
        {
            Caption = 'Warden Success Rate (%)';
            DataClassification = CustomerContent;
            DecimalPlaces = 1;
            MinValue = 0;
            MaxValue = 100;
            ToolTip = 'Specifies the mission success rate percentage for this Warden.';
        }
        field(58005; "Warden Compliance Score (%)"; Decimal)
        {
            Caption = 'Warden Compliance Score (%)';
            DataClassification = CustomerContent;
            DecimalPlaces = 1;
            MinValue = 0;
            MaxValue = 100;
            ToolTip = 'Specifies the overall ethical compliance score for this Warden.';
        }
    }
}
