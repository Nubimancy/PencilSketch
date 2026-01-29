namespace Nubimancy.CoreFoundation.Guild;

table 80011 "Guild Member"
{
    Caption = 'Guild Member';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Guild Code"; Code[20])
        {
            Caption = 'Guild Code';
            TableRelation = Guild.Code;
            ToolTip = 'Specifies the guild this member belongs to.';
        }
        field(2; "Member No."; Code[20])
        {
            Caption = 'Member No.';
            NotBlank = true;
            ToolTip = 'Specifies the unique identifier for this guild member.';
        }
        field(3; "Member Name"; Text[100])
        {
            Caption = 'Member Name';
            ToolTip = 'Specifies the name of the guild member.';
        }
        field(10; "Role"; Text[50])
        {
            Caption = 'Role';
            ToolTip = 'Specifies the role or position of this member within the guild.';
        }
        field(20; "Join Date"; Date)
        {
            Caption = 'Join Date';
            ToolTip = 'Specifies the date this member joined the guild.';
        }
        field(30; Status; Option)
        {
            Caption = 'Status';
            OptionMembers = " ",Active,Inactive,Suspended;
            OptionCaption = ' ,Active,Inactive,Suspended';
            ToolTip = 'Specifies the current membership status.';
        }
        field(40; "Resource No."; Code[20])
        {
            Caption = 'Resource No.';
            TableRelation = Resource."No.";
            ToolTip = 'Specifies the BC Resource linked to this guild member for scheduling and costing.';
        }
    }

    keys
    {
        key(PK; "Guild Code", "Member No.")
        {
            Clustered = true;
        }
        key(StatusKey; Status)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Member No.", "Member Name", "Guild Code")
        {
        }
    }
}
