namespace Nubimancy.SportsBroadcasting.Narrative;

table 55032 HallofFameEntry
{
    Caption = 'Hall of Fame Entry';
    DataClassification = CustomerContent;

    fields
    {
        field(1; EntryNo.; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique identifier for this Hall of Fame entry.';
            ApplicationArea = All;
            AutoIncrement = true;
        }
        field(10; EntryType; Enum "Hall of Fame Type")
        {
            Caption = 'Entry Type';
            ToolTip = 'Specifies the type of Hall of Fame entry.';
            ApplicationArea = All;
        }
        field(11; InducteeName; Text[100])
        {
            Caption = 'Inductee Name';
            ToolTip = 'Specifies the name of the inductee.';
            ApplicationArea = All;
        }
        field(12; FighterCode; Code[20])
        {
            Caption = 'Fighter Code';
            ToolTip = 'Specifies the fighter code (for fighter inductees).';
            ApplicationArea = All;
        }
        field(20; InductionDate; Date)
        {
            Caption = 'Induction Date';
            ToolTip = 'Specifies when this entry was inducted.';
            ApplicationArea = All;
        }
        field(21; InductionSeason; Code[20])
        {
            Caption = 'Induction Season';
            ToolTip = 'Specifies the season of induction.';
            ApplicationArea = All;
        }
        field(30; AchievementSummary; Text[250])
        {
            Caption = 'Achievement Summary';
            ToolTip = 'Specifies a summary of achievements.';
            ApplicationArea = All;
        }
        field(31; CareerHighlights; Blob)
        {
            Caption = 'Career Highlights';
            ToolTip = 'Specifies detailed career highlights.';
            ApplicationArea = All;
        }
        field(40; TotalSeasons; Integer)
        {
            Caption = 'Total Seasons';
            ToolTip = 'Specifies the total number of seasons competed.';
            ApplicationArea = All;
        }
        field(41; TotalMatches; Integer)
        {
            Caption = 'Total Matches';
            ToolTip = 'Specifies the total number of matches.';
            ApplicationArea = All;
        }
        field(42; WinRecord; Integer)
        {
            Caption = 'Win Record';
            ToolTip = 'Specifies the total wins.';
            ApplicationArea = All;
        }
        field(43; ChampionshipWins; Integer)
        {
            Caption = 'Championship Wins';
            ToolTip = 'Specifies the number of championships won.';
            ApplicationArea = All;
        }
        field(44; PeakQualifications; Integer)
        {
            Caption = 'Peak Qualifications';
            ToolTip = 'Specifies the number of Peak championship qualifications.';
            ApplicationArea = All;
        }
        field(50; LegendaryMatchNo.; Code[20])
        {
            Caption = 'Legendary Match No.';
            ToolTip = 'Specifies the most legendary match (for match entries).';
            ApplicationArea = All;
        }
        field(51; HistoricalSignificance; Text[250])
        {
            Caption = 'Historical Significance';
            ToolTip = 'Specifies the historical significance of this entry.';
            ApplicationArea = All;
        }
        field(60; DisplayOrder; Integer)
        {
            Caption = 'Display Order';
            ToolTip = 'Specifies the display order in Hall of Fame.';
            ApplicationArea = All;
        }
        field(61; FeaturedEntry; Boolean)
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
