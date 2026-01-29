namespace Nubimancy.SportsBroadcasting.Narrative;

table 55030 "Season Narrative"
{
    Caption = 'Season Narrative';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Narrative Code"; Code[20])
        {
            Caption = 'Narrative Code';
            ToolTip = 'Specifies the unique identifier for this season narrative.';
            ApplicationArea = All;
        }
        field(10; "Narrative Type"; Enum "Narrative Type")
        {
            Caption = 'Narrative Type';
            ToolTip = 'Specifies the type of narrative (rivalry, underdog story, championship race, etc.).';
            ApplicationArea = All;
        }
        field(11; Title; Text[100])
        {
            Caption = 'Title';
            ToolTip = 'Specifies the title of this narrative.';
            ApplicationArea = All;
        }
        field(12; Description; Text[250])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of this narrative.';
            ApplicationArea = All;
        }
        field(13; "Full Story"; Blob)
        {
            Caption = 'Full Story';
            ToolTip = 'Specifies the full storyline content.';
            ApplicationArea = All;
        }
        field(20; "Season Code"; Code[20])
        {
            Caption = 'Season Code';
            ToolTip = 'Specifies the season this narrative belongs to.';
            ApplicationArea = All;
        }
        field(21; "Tournament Code"; Code[20])
        {
            Caption = 'Tournament Code';
            ToolTip = 'Specifies the tournament related to this narrative.';
            ApplicationArea = All;
        }
        field(30; "Primary Fighter Code"; Code[20])
        {
            Caption = 'Primary Fighter Code';
            ToolTip = 'Specifies the primary fighter in this narrative.';
            ApplicationArea = All;
        }
        field(31; "Secondary Fighter Code"; Code[20])
        {
            Caption = 'Secondary Fighter Code';
            ToolTip = 'Specifies the secondary fighter (for rivalries).';
            ApplicationArea = All;
        }
        field(40; "Storyline Tags"; Text[250])
        {
            Caption = 'Storyline Tags';
            ToolTip = 'Specifies tags for categorizing this narrative (e.g., "Fire/Ice Rivalry", "Peak Championship").';
            ApplicationArea = All;
        }
        field(41; "Promotional Priority"; Integer)
        {
            Caption = 'Promotional Priority';
            ToolTip = 'Specifies the priority for promotional use (1-10, higher is more important).';
            ApplicationArea = All;
        }
        field(50; "Match Count"; Integer)
        {
            Caption = 'Match Count';
            ToolTip = 'Specifies the number of matches in this narrative.';
            ApplicationArea = All;
            Editable = false;
        }
        field(51; "Win-Loss Record"; Text[20])
        {
            Caption = 'Win-Loss Record';
            ToolTip = 'Specifies the win-loss record (e.g., "3-2").';
            ApplicationArea = All;
        }
        field(52; "Avg Score Differential"; Decimal)
        {
            Caption = 'Avg Score Differential';
            ToolTip = 'Specifies the average score differential in matches.';
            ApplicationArea = All;
            Editable = false;
        }
        field(60; "Fan Engagement Score"; Decimal)
        {
            Caption = 'Fan Engagement Score';
            ToolTip = 'Specifies the fan engagement score for this narrative.';
            ApplicationArea = All;
            Editable = false;
        }
        field(61; "Trending"; Boolean)
        {
            Caption = 'Trending';
            ToolTip = 'Specifies whether this narrative is currently trending.';
            ApplicationArea = All;
        }
        field(70; Status; Enum "Narrative Status")
        {
            Caption = 'Status';
            ToolTip = 'Specifies the status of this narrative.';
            ApplicationArea = All;
        }
        field(71; "Start Date"; Date)
        {
            Caption = 'Start Date';
            ToolTip = 'Specifies when this narrative began.';
            ApplicationArea = All;
        }
        field(72; "Last Update Date"; Date)
        {
            Caption = 'Last Update Date';
            ToolTip = 'Specifies when this narrative was last updated.';
            ApplicationArea = All;
            Editable = false;
        }
    }

    keys
    {
        key(PK; "Narrative Code")
        {
            Clustered = true;
        }
        key(TypeKey; "Narrative Type", Status)
        {
        }
        key(TrendingKey; Trending, "Fan Engagement Score")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Narrative Code", Title, "Narrative Type", Status)
        {
        }
    }

    trigger OnModify()
    begin
        "Last Update Date" := Today();
    end;

    procedure GetFullStory() StoryText: Text
    var
        InStream: InStream;
    begin
        CalcFields("Full Story");
        "Full Story".CreateInStream(InStream, TextEncoding::UTF8);
        InStream.ReadText(StoryText);
    end;

    procedure SetFullStory(StoryText: Text)
    var
        OutStream: OutStream;
    begin
        Clear("Full Story");
        "Full Story".CreateOutStream(OutStream, TextEncoding::UTF8);
        OutStream.WriteText(StoryText);
        Modify();
    end;
}
