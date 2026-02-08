namespace Nubimancy.CoreFoundation.Guild;

table 80012 GuildCertification
{
    Caption = 'Guild Certification';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            NotBlank = true;
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the description of this certification type.';
        }
        field(10; GuildCode; Code[20])
        {
            Caption = 'Guild Code';
            TableRelation = Guild.Code;
            ToolTip = 'Specifies the guild that issues this certification.';
        }
        field(20; RequiredTrainingHours; Decimal)
        {
            Caption = 'Required Training Hours';
            MinValue = 0;
            ToolTip = 'Specifies the minimum training hours required to obtain this certification.';
        }
        field(30; ValidityPeriod(Months); Integer)
        {
            Caption = 'Validity Period (Months)';
            MinValue = 0;
            ToolTip = 'Specifies how many months this certification remains valid before renewal is required.';
        }
        field(40; SkillLevel; Option)
        {
            Caption = 'Skill Level';
            OptionMembers = " ",Apprentice,Journeyman,Master,Grandmaster;
            OptionCaption = ' ,Apprentice,Journeyman,Master,Grandmaster';
            ToolTip = 'Specifies the minimum skill level required for this certification.';
        }
    }

    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
        key(GuildKey; "Guild Code")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Code", Description, "Guild Code")
        {
        }
    }
}
