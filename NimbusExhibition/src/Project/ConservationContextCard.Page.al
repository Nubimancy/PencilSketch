namespace Nubimancy.Exhibition.Project;

page 82032 ConservationContextCard
{
    Caption = 'Conservation Context Card';
    PageType = Card;
    SourceTable = ConservationContext;
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';

                field(Code; Rec.Code)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique code for this conservation context.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies a description of the conservation context.';
                }
                field(ContextType; Rec.ContextType)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of conservation context.';
                }
                field(PrimarySpeciesCode; Rec.PrimarySpeciesCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the primary species code associated with this conservation context.';
                }
                field(ClimateZone; Rec.ClimateZone)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the climate zone requirements for this conservation context.';
                }
            }
            group(Requirements)
            {
                Caption = 'Requirements';

                field(ConservationRequirements; Rec.ConservationRequirements)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the conservation requirements for this context.';
                    MultiLine = true;
                }
                field(RegulatoryRestrictions; Rec.RegulatoryRestrictions)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies any regulatory restrictions that apply to this conservation context.';
                    MultiLine = true;
                }
            }
        }
    }
}
