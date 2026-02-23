namespace Nubimancy.CaravanFestival.Customs;

using Nubimancy.CaravanFestival.Compliance;

/// <summary>
/// Extends CulturalComplianceRule (table 52010) with two computed fields that
/// CustomsProcessingEngine populates when diplomatic status is applied to a clearance rule:
///
///   DiplomaticStatusCode      — Stores the resolved status label (e.g. "FriendlyAlly")
///                               for display and audit purposes.
///   ComputedProcessingHours   — The adjusted processing time after the diplomatic
///                               multiplier has been applied to the base delay.
///
/// These fields are written by CustomsProcessingEngine.ApplyDiplomaticStatusToRule
/// and are visible on CulturalComplianceMonitor so logistics coordinators can see
/// the effective border wait time for the active hero.
/// </summary>
tableextension 52022 CustomsClearanceStatusExt extends "Cultural Compliance Rule"
{
    fields
    {
        field(200; DiplomaticStatusCode; Text[50])
        {
            Caption = 'Diplomatic Status';
            ToolTip = 'Specifies the hero diplomatic status that was applied when computing customs processing hours for this rule.';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(201; ComputedProcessingHours; Decimal)
        {
            Caption = 'Computed Processing Hours';
            ToolTip = 'Specifies the adjusted customs processing time (hours) after applying the hero diplomatic status multiplier to the base delay.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
            Editable = false;
        }
    }
}
