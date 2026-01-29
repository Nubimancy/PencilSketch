namespace Nubimancy.SportsBroadcasting.Promotion;

using Nubimancy.SportsBroadcasting.Enums;
using Nubimancy.CoreFoundation.Geographic;
using Nubimancy.Exhibition.Event;

table 55001 "Promotional Campaign"
{
    Caption = 'Promotional Campaign';
    DataClassification = CustomerContent;
    LookupPageId = "Promotional Campaign Workspace";
    DrillDownPageId = "Promotional Campaign Workspace";

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            ToolTip = 'Specifies the unique code for this promotional campaign.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of the promotional campaign.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(3; "Campaign Status"; Enum "Campaign Status")
        {
            Caption = 'Campaign Status';
            ToolTip = 'Specifies the current status of the campaign.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(4; "Target City Code"; Code[20])
        {
            Caption = 'Target City Code';
            ToolTip = 'Specifies the city this campaign targets.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = City.Code;
        }
        field(5; "Event No."; Code[20])
        {
            Caption = 'Event No.';
            ToolTip = 'Specifies the event this campaign promotes.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Event Header"."No.";
        }
        field(10; "Promotional Content"; Text[2048])
        {
            Caption = 'Promotional Content';
            ToolTip = 'Specifies the promotional content text for this campaign.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(11; "Cultural Adjusted Content"; Text[2048])
        {
            Caption = 'Cultural Adjusted Content';
            ToolTip = 'Specifies the culturally adjusted version of the promotional content.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(20; "Start Date"; Date)
        {
            Caption = 'Start Date';
            ToolTip = 'Specifies the start date of the promotional campaign.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(21; "End Date"; Date)
        {
            Caption = 'End Date';
            ToolTip = 'Specifies the end date of the promotional campaign.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(22; "Distribution Delay Days"; Integer)
        {
            Caption = 'Distribution Delay Days';
            ToolTip = 'Specifies a delay in days before distributing to this city (e.g. cultural mourning period).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(30; "Cultural Validation Passed"; Boolean)
        {
            Caption = 'Cultural Validation Passed';
            ToolTip = 'Specifies whether the campaign content has passed cultural validation for the target city.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(31; "Validation Error"; Text[250])
        {
            Caption = 'Validation Error';
            ToolTip = 'Specifies the cultural validation error message if validation failed.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(40; "Include Tavern Network"; Boolean)
        {
            Caption = 'Include Tavern Network';
            ToolTip = 'Specifies whether to distribute via Thorin''s tavern network.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(41; "Sponsorship Code"; Code[20])
        {
            Caption = 'Sponsorship Code';
            ToolTip = 'Specifies the sponsorship arrangement for this campaign.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(50; "Estimated Reach"; Integer)
        {
            Caption = 'Estimated Reach';
            ToolTip = 'Specifies the estimated audience reach for this campaign.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(51; "Actual Reach"; Integer)
        {
            Caption = 'Actual Reach';
            ToolTip = 'Specifies the actual measured audience reach for this campaign.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
    }

    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
        key(StatusKey; "Campaign Status", "Start Date")
        {
        }
        key(CityKey; "Target City Code", "Campaign Status")
        {
        }
        key(EventKey; "Event No.")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Code", Description, "Campaign Status", "Target City Code")
        {
        }
    }
}
