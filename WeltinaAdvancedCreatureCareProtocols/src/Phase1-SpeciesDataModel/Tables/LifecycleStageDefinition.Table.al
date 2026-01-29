namespace Nubimancy.CreatureCare.Species;

table 56001 "Lifecycle Stage Definition"
{
    Caption = 'Lifecycle Stage Definition';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Species Code"; Code[20])
        {
            Caption = 'Species Code';
            ToolTip = 'Specifies the species this lifecycle stage definition belongs to.';
            TableRelation = "Species Profile"."Species Code";
        }
        field(2; "Lifecycle Stage"; Enum "Lifecycle Stage")
        {
            Caption = 'Lifecycle Stage';
            ToolTip = 'Specifies the lifecycle stage being defined.';
        }
        field(10; "Min. Age (Years)"; Decimal)
        {
            Caption = 'Min. Age (Years)';
            ToolTip = 'Specifies the minimum age in years for this lifecycle stage.';
        }
        field(11; "Max. Age (Years)"; Decimal)
        {
            Caption = 'Max. Age (Years)';
            ToolTip = 'Specifies the maximum age in years for this lifecycle stage.';
        }
        field(20; "Meals Per Day"; Integer)
        {
            Caption = 'Meals Per Day';
            ToolTip = 'Specifies the number of meals required per day at this stage.';
        }
        field(21; "Diet Notes"; Text[250])
        {
            Caption = 'Diet Notes';
            ToolTip = 'Specifies any special dietary notes for this lifecycle stage.';
        }
        field(30; "Min. Enclosure Size (sqm)"; Decimal)
        {
            Caption = 'Min. Enclosure Size (sqm)';
            ToolTip = 'Specifies the minimum enclosure size in square meters for this stage.';
        }
        field(31; "Care Requirements"; Text[250])
        {
            Caption = 'Care Requirements';
            ToolTip = 'Specifies the stage-specific care requirements.';
        }
        field(40; "Vet Exam Required on Entry"; Boolean)
        {
            Caption = 'Vet Exam Required on Entry';
            ToolTip = 'Specifies whether a veterinary exam is required when entering this stage.';
        }
        field(41; "Visitor Interaction Allowed"; Boolean)
        {
            Caption = 'Visitor Interaction Allowed';
            ToolTip = 'Specifies whether visitor interaction is permitted at this lifecycle stage.';
        }
    }

    keys
    {
        key(PK; "Species Code", "Lifecycle Stage")
        {
            Clustered = true;
        }
    }
}
