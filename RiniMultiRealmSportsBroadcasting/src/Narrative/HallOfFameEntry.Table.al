namespace Nubimancy.SportsBroadcasting.Narrative;

table 55032 "Hall of Fame Entry"
{
    Caption = 'Hall of Fame Entry';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique identifier for this Hall of Fame entry.';
            ApplicationArea = All;
            AutoIncrement = true;
        }
        field(10; "Entry Type"; Enum "Hall of Fame Type")
        {
            Caption = 'Entry Type';
            ToolTip = 'Specifies the type of Hall of Fame entry.';
            ApplicationArea = All;
        }
        field(11; "Inductee Name"; Text[100])
        {
            Caption = 'Inductee Name';
            ToolTip = 'Specifies the name of the inductee.';
            ApplicationArea = All;
        }
        field(12; "Fighter Code"; Code[20])
        {
            Caption = 'Fighter Code';
            ToolTip = 'Specifies the fighter code (for fighter inductees).';
            ApplicationArea = All;
        }
        field(20; "Induction Date"; Date)
        {
            Caption = 'Induction Date';
            ToolTip = 'Specifies when this entry was inducted.';
            ApplicationArea = All;
        }
        field(21; "Induction Season"; Code[20])
        {
            Caption = 'Induction Season';
            ToolTip = 'Specifies the season of induction.';
            ApplicationArea = All;
        }
        field(30; "Achievement Summary"; Text[250])
        {
            Caption = 'Achievement Summary';
            ToolTip = 'Specifies a summary of achievements.';
            ApplicationArea = All;
        }
        field(31; "Career Highlights"; Blob)
        {
            Caption = 'Career Highlights';
            ToolTip = 'Specifies detailed career highlights.';
            ApplicationArea = All;
        }
        field(40; "Total Seasons"; Integer)
        {
            Caption = 'Total Seasons';
            ToolTip = 'Specifies the total number of seasons competed.';
            ApplicationArea = All;
        }
        field(41; "Total Matches"; Integer)
        {
            Caption = 'Total Matches';
            ToolTip = 'Specifies the total number of matches.';
            ApplicationArea = All;
        }
        field(42; "Win Record"; Integer)
        {
            Caption = 'Win Record';
            ToolTip = 'Specifies the total wins.';
            ApplicationArea = All;
        }
        field(43; "Championship Wins"; Integer)
        {
            Caption = 'Championship Wins';
            ToolTip = 'Specifies the number of championships won.';
            ApplicationArea = All;
        }
        field(44; "Peak Qualifications"; Integer)
        {
            Caption = 'Peak Qualifications';
            ToolTip = 'Specifies the number of Peak championship qualifications.';
            ApplicationArea = All;
        }
        field(50; "Legendary Match No."; Code[20])
        {
            Caption = 'Legendary Match No.';
            ToolTip = 'Specifies the most legendary match (for match entries).';
            ApplicationArea = All;
        }
        field(51; "Historical Significance"; Text[250])
        {
            Caption = 'Historical Significance';
            ToolTip = 'Specifies the historical significance of this entry.';
            ApplicationArea = All;
        }
        field(60; "Display Order"; Integer)
        {
            Caption = 'Display Order';
            ToolTip = 'Specifies the display order in Hall of Fame.';
            ApplicationArea = All;
        }
        field(61; "Featured Entry"; Boolean)
        {
            Caption = 'Featured Entry';
            ToolTip = 'Specifies whether this is a featured entry.';
            ApplicationArea = All;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(InductionKey; "Induction Date")
        {
        }
        key(DisplayKey; "Display Order", "Featured Entry")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Entry No.", "Inductee Name", "Entry Type", "Induction Date")
        {
        }
    }

    procedure GetCareerHighlights() HighlightsText: Text
    var
        InStream: InStream;
    begin
        CalcFields("Career Highlights");
        "Career Highlights".CreateInStream(InStream, TextEncoding::UTF8);
        InStream.ReadText(HighlightsText);
    end;

    procedure SetCareerHighlights(HighlightsText: Text)
    var
        OutStream: OutStream;
    begin
        Clear("Career Highlights");
        "Career Highlights".CreateOutStream(OutStream, TextEncoding::UTF8);
        OutStream.WriteText(HighlightsText);
        Modify();
    end;
}
