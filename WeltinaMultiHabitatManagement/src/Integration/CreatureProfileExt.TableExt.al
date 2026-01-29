namespace Nubimancy.MultiHabitat.Integration;

using Nubimancy.MultiHabitat.Habitat;

/// Extends the Creature Care PTE's Creature Profile table with habitat and educational fields.
/// This table extension depends on Advanced Creature Care Protocols PTE (56,000-56,799).
tableextension 58002 "Creature Profile Ext." extends "Creature Profile"
{
    fields
    {
        field(58000; "Current Habitat Code"; Code[20])
        {
            Caption = 'Current Habitat Code';
            DataClassification = CustomerContent;
            TableRelation = "Habitat Profile".Code;
            ToolTip = 'Specifies the habitat this creature is currently assigned to.';
        }
        field(58001; "Current Habitat Name"; Text[100])
        {
            Caption = 'Current Habitat Name';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the name of the current habitat.';
        }
        field(58010; "Educational Interaction Eligible"; Boolean)
        {
            Caption = 'Educational Interaction Eligible';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether this creature is eligible for educational program interactions.';
        }
        field(58011; "Educational Eligibility Reason"; Text[250])
        {
            Caption = 'Educational Eligibility Reason';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the reason for the current educational eligibility status.';
        }
        field(58012; "Last Eligibility Check Date"; Date)
        {
            Caption = 'Last Eligibility Check Date';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the date of the last educational eligibility assessment.';
        }
    }
}
