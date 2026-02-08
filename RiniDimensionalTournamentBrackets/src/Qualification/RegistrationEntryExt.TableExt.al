namespace Nubimancy.Tournament.Qualification;

using Nubimancy.Exhibition.Event;
using Nubimancy.Tournament.Arena;
using Nubimancy.Tournament.Fighter;

tableextension 53030 RegEntryQualificationExt extends "Registration Entry"
{
    fields
    {
        field(53030; PTETotalQualificationPoints; Decimal)
        {
            Caption = 'Total Qualification Points';
            ToolTip = 'Specifies the total qualification points for this fighter across all arenas.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 2;
        }
        field(53031; PTEQualificationStatus; Enum QualificationStatus)
        {
            Caption = 'Qualification Status';
            ToolTip = 'Specifies the current qualification status of this fighter.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(53032; PTEPreferredArenaType; Enum ArenaType)
        {
            Caption = 'Preferred Arena Type';
            ToolTip = 'Specifies the fighter preferred arena type.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(53033; PTESecondaryArenaType; Enum ArenaType)
        {
            Caption = 'Secondary Arena Type';
            ToolTip = 'Specifies the fighter secondary arena preference.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(53034; PTECombatStyle; Enum CombatStyle)
        {
            Caption = 'Combat Style';
            ToolTip = 'Specifies the fighter primary combat style.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(53035; PTEWeightClass; Enum WeightClass)
        {
            Caption = 'Weight Class';
            ToolTip = 'Specifies the fighter weight class.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(53036; PTESeasonCode; Code[20])
        {
            Caption = 'Season Code';
            ToolTip = 'Specifies the qualification season.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Season;
        }
    }
}
