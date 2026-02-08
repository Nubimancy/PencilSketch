namespace Nubimancy.Exhibition.Project;

using Nubimancy.CoreFoundation.Geographic;

table 82031 ConservationContext
{
    Caption = 'Conservation Context';
    DataClassification = CustomerContent;
    LookupPageId = ConservationContextList;
    DrillDownPageId = ConservationContextList;

    fields
    {
        field(1; Code; Code[20])
        {
            Caption = 'Code';
            ToolTip = 'Specifies the unique code for this conservation context.';
            NotBlank = true;
        }
        field(10; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of the conservation context.';
        }
        field(20; ContextType; Enum ConservationType)
        {
            Caption = 'Context Type';
            ToolTip = 'Specifies the type of conservation context.';
        }
        field(30; PrimarySpeciesCode; Code[50])
        {
            Caption = 'Primary Species Code';
            ToolTip = 'Specifies the primary species code associated with this conservation context.';
        }
        field(40; ClimateZone; Enum ClimateZone)
        {
            Caption = 'Climate Zone';
            ToolTip = 'Specifies the climate zone requirements for this conservation context.';
        }
        field(50; ConservationRequirements; Text[250])
        {
            Caption = 'Conservation Requirements';
            ToolTip = 'Specifies the conservation requirements for this context.';
        }
        field(60; RegulatoryRestrictions; Text[250])
        {
            Caption = 'Regulatory Restrictions';
            ToolTip = 'Specifies any regulatory restrictions that apply to this conservation context.';
        }
    }

    keys
    {
        key(PK; Code)
        {
            Clustered = true;
        }
        key(Type; ContextType)
        {
        }
    }
}
