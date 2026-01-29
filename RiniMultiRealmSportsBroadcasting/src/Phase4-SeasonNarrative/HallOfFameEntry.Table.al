namespace Nubimancy.SportsBroadcasting.Narrative;

table 55007 "Hall of Fame Entry"
{
    Caption = 'Hall of Fame Entry';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for this Hall of Fame record.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(2; "Fighter Contact No."; Code[20])
        {
            Caption = 'Fighter Contact No.';
            ToolTip = 'Specifies the contact record for the Hall of Fame inductee.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Contact."No.";
        }
        field(3; "Fighter Name"; Text[100])
        {
            Caption = 'Fighter Name';
            ToolTip = 'Specifies the name of the Hall of Fame inductee.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(10; "Induction Date"; Date)
        {
            Caption = 'Induction Date';
            ToolTip = 'Specifies the date the fighter was inducted into the Hall of Fame.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(11; "Career Start Date"; Date)
        {
            Caption = 'Career Start Date';
            ToolTip = 'Specifies the date the fighter''s career began.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(12; "Career End Date"; Date)
        {
            Caption = 'Career End Date';
            ToolTip = 'Specifies the date the fighter retired or career ended.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(20; "Total Seasons"; Integer)
        {
            Caption = 'Total Seasons';
            ToolTip = 'Specifies the total number of seasons the fighter competed.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(21; "Total Matches"; Integer)
        {
            Caption = 'Total Matches';
            ToolTip = 'Specifies the total number of matches fought.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(22; "Total Wins"; Integer)
        {
            Caption = 'Total Wins';
            ToolTip = 'Specifies the total number of wins.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(23; "Peak Qualifications"; Integer)
        {
            Caption = 'Peak Qualifications';
            ToolTip = 'Specifies the number of Peak championship qualifications.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(24; "Peak Championships"; Integer)
        {
            Caption = 'Peak Championships';
            ToolTip = 'Specifies the number of Peak championships won.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(30; "Career Highlights"; Text[2048])
        {
            Caption = 'Career Highlights';
            ToolTip = 'Specifies the career highlights and legendary moments.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(31; "Legendary Matches"; Text[2048])
        {
            Caption = 'Legendary Matches';
            ToolTip = 'Specifies descriptions of legendary matches in the fighter''s career.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(40; "Legacy Title"; Text[100])
        {
            Caption = 'Legacy Title';
            ToolTip = 'Specifies the honorific legacy title (e.g., The Unbreakable, Flame Emperor).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(41; "Narrative Tags"; Text[250])
        {
            Caption = 'Narrative Tags';
            ToolTip = 'Specifies storyline tags associated with this Hall of Fame entry.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(FighterKey; "Fighter Contact No.")
        {
        }
        key(InductionKey; "Induction Date")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Entry No.", "Fighter Name", "Legacy Title")
        {
        }
        fieldgroup(Brick; "Fighter Name", "Legacy Title", "Peak Championships", "Total Wins")
        {
        }
    }
}
