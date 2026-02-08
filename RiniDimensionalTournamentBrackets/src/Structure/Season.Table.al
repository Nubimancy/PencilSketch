namespace Nubimancy.Tournament.Structure;

table 53020 Season
{
    Caption = 'Season';
    DataClassification = CustomerContent;
    LookupPageId = "Season List";
    DrillDownPageId = "Season List";

    fields
    {
        field(1; Code; Code[20])
        {
            Caption = 'Code';
            ToolTip = 'Specifies the unique code for the season.';
            ApplicationArea = All;
            NotBlank = true;
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the description of the season.';
            ApplicationArea = All;
        }
        field(10; StartDate; Date)
        {
            Caption = 'Start Date';
            ToolTip = 'Specifies the start date of the season.';
            ApplicationArea = All;
        }
        field(11; EndDate; Date)
        {
            Caption = 'End Date';
            ToolTip = 'Specifies the end date of the season.';
            ApplicationArea = All;
        }
        field(20; Status; Enum SeasonStatus)
        {
            Caption = 'Status';
            ToolTip = 'Specifies the current status of the season.';
            ApplicationArea = All;
        }
        field(30; DefaultTournamentFormat; Option)
        {
            Caption = 'Default Tournament Format';
            ToolTip = 'Specifies the default tournament format for this season.';
            ApplicationArea = All;
            OptionMembers = " ","Single Elimination","Double Elimination","Round Robin";
            OptionCaption = ' ,Single Elimination,Double Elimination,Round Robin';
        }
    }

    keys
    {
        key(PK; Code)
        {
            Clustered = true;
        }
        key(StatusKey; Status)
        {
        }
        key(DateKey; StartDate)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; Code, Description, Status)
        {
        }
    }
}
