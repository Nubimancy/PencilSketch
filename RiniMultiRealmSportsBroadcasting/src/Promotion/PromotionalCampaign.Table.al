namespace Nubimancy.SportsBroadcasting.Promotion;

using Nubimancy.Core.Geography;

table 55010 PromotionalCampaign
{
    Caption = 'Promotional Campaign';
    DataClassification = CustomerContent;

    fields
    {
        field(1; CampaignNo.; Code[20])
        {
            Caption = 'Campaign No.';
            ToolTip = 'Specifies the unique identifier for this promotional campaign.';
            ApplicationArea = All;
        }
        field(10; CampaignName; Text[100])
        {
            Caption = 'Campaign Name';
            ToolTip = 'Specifies the name of this promotional campaign.';
            ApplicationArea = All;
        }
        field(11; Description; Text[250])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of this promotional campaign.';
            ApplicationArea = All;
        }
        field(12; CampaignType; Enum "Campaign Type")
        {
            Caption = 'Campaign Type';
            ToolTip = 'Specifies the type of promotional campaign.';
            ApplicationArea = All;
        }
        field(20; TargetCityCode; Code[20])
        {
            Caption = 'Target City Code';
            ToolTip = 'Specifies the city this campaign targets. Blank for multi-city campaigns.';
            ApplicationArea = All;
            TableRelation = City."City Code";
        }
        field(21; Multi-CityCampaign; Boolean)
        {
            Caption = 'Multi-City Campaign';
            ToolTip = 'Specifies whether this campaign targets multiple cities.';
            ApplicationArea = All;
        }
        field(30; StartDate; Date)
        {
            Caption = 'Start Date';
            ToolTip = 'Specifies the start date for this campaign.';
            ApplicationArea = All;
        }
        field(31; EndDate; Date)
        {
            Caption = 'End Date';
            ToolTip = 'Specifies the end date for this campaign.';
            ApplicationArea = All;
        }
        field(32; Status; Enum "Campaign Status")
        {
            Caption = 'Status';
            ToolTip = 'Specifies the current status of this campaign.';
            ApplicationArea = All;
        }
        field(40; RelatedEventNo.; Code[20])
        {
            Caption = 'Related Event No.';
            ToolTip = 'Specifies the event this campaign promotes.';
            ApplicationArea = All;
        }
        field(41; RelatedTournamentCode; Code[20])
        {
            Caption = 'Related Tournament Code';
            ToolTip = 'Specifies the tournament this campaign promotes.';
            ApplicationArea = All;
        }
        field(50; PromotionContent; Blob)
        {
            Caption = 'Promotion Content';
            ToolTip = 'Specifies the content for this promotional campaign.';
            ApplicationArea = All;
        }
        field(51; CulturalValidationStatus; Enum "Cultural Validation Status")
        {
            Caption = 'Cultural Validation Status';
            ToolTip = 'Specifies whether this campaign passed cultural validation.';
            ApplicationArea = All;
        }
        field(52; ValidationNotes; Text[250])
        {
            Caption = 'Validation Notes';
            ToolTip = 'Specifies notes from cultural validation.';
            ApplicationArea = All;
        }
        field(60; IncludeTavernNetwork; Boolean)
        {
            Caption = 'Include Tavern Network';
            ToolTip = 'Specifies whether to distribute via tavern network.';
            ApplicationArea = All;
        }
        field(61; TavernWatchParty; Boolean)
        {
            Caption = 'Tavern Watch Party';
            ToolTip = 'Specifies whether this campaign includes tavern watch parties.';
            ApplicationArea = All;
        }
        field(70; CreatedDateTime; DateTime)
        {
            Caption = 'Created Date Time';
            ToolTip = 'Specifies when this campaign was created.';
            ApplicationArea = All;
            Editable = false;
        }
        field(71; CreatedBy; Code[50])
        {
            Caption = 'Created By';
            ToolTip = 'Specifies the user who created this campaign.';
            ApplicationArea = All;
            Editable = false;
        }
    }

    keys
    {
        key(PK; "Campaign No.")
        {
            Clustered = true;
        }
        key(StatusKey; Status, "Start Date")
        {
        }
        key(CityKey; "Target City Code", "Start Date")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Campaign No.", "Campaign Name", "Campaign Type", Status)
        {
        }
    }

    trigger OnInsert()
    begin
        "Created Date Time" := CurrentDateTime();
        "Created By" := CopyStr(UserId(), 1, MaxStrLen("Created By"));
        Status := Status::Draft;
        "Cultural Validation Status" := "Cultural Validation Status"::"Not Validated";
    end;

    procedure GetContent() ContentText: Text
    var
        InStream: InStream;
    begin
        CalcFields("Promotion Content");
        "Promotion Content".CreateInStream(InStream, TextEncoding::UTF8);
        InStream.ReadText(ContentText);
    end;

    procedure SetContent(ContentText: Text)
    var
        OutStream: OutStream;
    begin
        Clear("Promotion Content");
        "Promotion Content".CreateOutStream(OutStream, TextEncoding::UTF8);
        OutStream.WriteText(ContentText);
        Modify();
    end;
}
