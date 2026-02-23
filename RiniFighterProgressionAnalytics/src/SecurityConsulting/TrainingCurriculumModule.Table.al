namespace Nubimancy.FighterProgression.SecurityConsulting;

table 54020 TrainingCurriculumModule
{
    Caption = 'Training Curriculum Module';
    DataClassification = CustomerContent;

    fields
    {
        field(1; ProgramNo.; Code[20])
        {
            Caption = 'Program No.';
            TableRelation = SecurityTrainingProgram.ProgramNo.;
            ToolTip = 'Specifies the security training program this module belongs to.';
        }
        field(2; ModuleNo.; Integer)
        {
            Caption = 'Module No.';
            MinValue = 1;
            ToolTip = 'Specifies the sequence number of this module within the program.';
        }
        field(3; ModuleName; Text[100])
        {
            Caption = 'Module Name';
            ToolTip = 'Specifies the name of this curriculum module.';
        }
        field(10; LearningObjectives; Text[250])
        {
            Caption = 'Learning Objectives';
            ToolTip = 'Specifies the learning objectives for this module.';
        }
        field(11; DurationHours; Decimal)
        {
            Caption = 'Duration Hours';
            DecimalPlaces = 1;
            MinValue = 0;
            ToolTip = 'Specifies the duration of this module in hours.';
        }
        field(12; PassCriteria; Text[250])
        {
            Caption = 'Pass Criteria';
            ToolTip = 'Specifies the criteria a participant must meet to pass this module.';
        }
        field(20; DeliveryMethod; Option)
        {
            Caption = 'Delivery Method';
            OptionMembers = Lecture,Practical,Simulation,Assessment;
            OptionCaption = 'Lecture,Practical,Simulation,Assessment';
            ToolTip = 'Specifies how this module is delivered to participants.';
        }
        field(21; Materials; Text[250])
        {
            Caption = 'Materials';
            ToolTip = 'Specifies the materials or equipment required for this module.';
        }
        field(30; IsMandatory; Boolean)
        {
            Caption = 'Is Mandatory';
            InitValue = true;
            ToolTip = 'Specifies whether this module is mandatory for program completion.';
        }
    }

    keys
    {
        key(PK; ProgramNo., ModuleNo.)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; ProgramNo., ModuleNo., ModuleName, DurationHours, IsMandatory)
        {
        }
    }
}
