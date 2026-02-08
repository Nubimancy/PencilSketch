namespace Nubimancy.Exhibition.Project;

page 82031 ConservationContextList
{
    Caption = 'Conservation Contexts';
    PageType = List;
    SourceTable = ConservationContext;
    ApplicationArea = All;
    UsageCategory = Lists;
    CardPageId = ConservationContextCard;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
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
        }
    }
}
