namespace Nimbus.Manufacturing.Components;

using Nimbus.Manufacturing.Components;

page 83002 MagicalComponentSpecCard
{
    Caption = 'Magical Component Specification Card';
    PageType = Card;
    SourceTable = MagicalComponentSpec;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field(No; Rec.No)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the specification number.';
                }
                field(ItemNo; Rec.ItemNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item number.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the description.';
                }
            }
            group(MagicalProperties)
            {
                Caption = 'Magical Properties';

                field(MagicalSchool; Rec.MagicalSchool)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the magical school.';
                }
                field(ElementalAffinity; Rec.ElementalAffinity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the elemental affinity.';
                }
                field(InherentPotency; Rec.InherentPotency)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the inherent potency (0-10).';
                }
            }
            group(Harvesting)
            {
                Caption = 'Harvesting & Sourcing';

                field(HarvestSeason; Rec.HarvestSeason)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the harvest season.';
                }
                field(OptimalMoonPhase; Rec.OptimalMoonPhase)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the optimal moon phase for harvesting.';
                }
                field(Rarity; Rec.Rarity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the rarity level.';
                }
                field(SourceLocation; Rec.SourceLocation)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the source location.';
                }
            }
            group(Storage)
            {
                Caption = 'Storage & Handling';

                field(StorageRequirements; Rec.StorageRequirements)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the storage requirements.';
                    MultiLine = true;
                }
                field(DegradationRate; Rec.DegradationRate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the degradation rate.';
                }
                field(ShelfLifeDays; Rec.ShelfLifeDays)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the shelf life in days.';
                }
                field(HandlingInstructions; Rec.HandlingInstructions)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the handling instructions.';
                    MultiLine = true;
                }
            }
            group(Safety)
            {
                Caption = 'Safety';

                field(SafetyWarnings; Rec.SafetyWarnings)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the safety warnings.';
                    MultiLine = true;
                }
            }
            group(Status)
            {
                Caption = 'Status';

                field(Blocked; Rec.Blocked)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the specification is blocked.';
                }
                field(LastModifiedDateTime; Rec.LastModifiedDateTime)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the record was last modified.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Links; Links)
            {
                ApplicationArea = All;
            }
            systempart(Notes; Notes)
            {
                ApplicationArea = All;
            }
        }
    }
}
