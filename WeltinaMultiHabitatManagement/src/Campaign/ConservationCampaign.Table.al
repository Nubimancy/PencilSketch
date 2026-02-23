namespace Nubimancy.MultiHabitat.Campaign;

using Nubimancy.MultiHabitat.Habitat;

/// <summary>
/// Manages public awareness and conservation campaigns, tracking target audience,
/// channel, conservation topic, linked species or habitat, and reach metrics.
/// Enables Weltina's public awareness activities to be managed and measured within
/// the same system as her conservation operations.
/// </summary>
table 58017 ConservationCampaign
{
    Caption = 'Conservation Campaign';
    DataClassification = CustomerContent;
    DrillDownPageId = "Conservation Campaign Card";
    LookupPageId = "Conservation Campaign Card";

    fields
    {
        field(1; CampaignNo.; Code[20])
        {
            Caption = 'Campaign No.';
            NotBlank = true;
            ToolTip = 'Specifies the unique campaign number.';
        }
        field(2; CampaignName; Text[100])
        {
            Caption = 'Campaign Name';
            NotBlank = true;
            ToolTip = 'Specifies the name of this conservation campaign.';
        }
        field(10; ConservationTopic; Text[100])
        {
            Caption = 'Conservation Topic';
            ToolTip = 'Specifies the conservation topic or message this campaign promotes (e.g., Dragon Population Decline, Wetland Preservation).';
        }
        field(11; TargetAudience; Text[100])
        {
            Caption = 'Target Audience';
            ToolTip = 'Specifies the intended audience for this campaign (e.g., School Children, Merchants, Noble Families, General Public).';
        }
        field(12; Channel; Text[100])
        {
            Caption = 'Channel';
            ToolTip = 'Specifies the communication channel (e.g., Magical Scroll Broadcast, Town Crier, Educational Visit, Enchanted Poster, Inter-Realm Symposium).';
        }
        field(20; LinkedSpeciesCode; Code[20])
        {
            Caption = 'Linked Species Code';
            ToolTip = 'Specifies the primary species this campaign aims to raise awareness about, for conservation context.';
        }
        field(21; LinkedHabitatCode; Code[20])
        {
            Caption = 'Linked Habitat Code';
            TableRelation = "Habitat Profile".Code;
            ToolTip = 'Specifies the primary habitat this campaign aims to raise awareness about, for conservation context.';
        }
        field(30; StartDate; Date)
        {
            Caption = 'Start Date';
            ToolTip = 'Specifies the campaign start date.';
        }
        field(31; EndDate; Date)
        {
            Caption = 'End Date';
            ToolTip = 'Specifies the campaign end date.';
        }
        field(40; Status; Code[20])
        {
            Caption = 'Status';
            ToolTip = 'Specifies the current campaign status (e.g., Planned, Active, Completed, Cancelled).';
        }
        field(50; ReachCount; Integer)
        {
            Caption = 'Reach Count';
            MinValue = 0;
            ToolTip = 'Specifies the total number of individuals reached by this campaign across all activities.';
        }
        field(51; No.ofActivities; Integer)
        {
            Caption = 'No. of Activities';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = count("Campaign Activity" where("Campaign No." = field(CampaignNo.)));
            ToolTip = 'Specifies the number of outreach activity lines for this campaign.';
        }
        field(60; Budget; Decimal)
        {
            Caption = 'Budget';
            DecimalPlaces = 2;
            MinValue = 0;
            ToolTip = 'Specifies the total allocated budget for this campaign.';
        }
        field(61; Notes; Text[250])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies any additional notes about the campaign goals or approach.';
        }
    }

    keys
    {
        key(PK; CampaignNo.)
        {
            Clustered = true;
        }
        key(StatusKey; Status, StartDate)
        {
        }
        key(SpeciesKey; LinkedSpeciesCode)
        {
        }
        key(HabitatKey; LinkedHabitatCode)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; CampaignNo., CampaignName, Status, StartDate)
        {
        }
        fieldgroup(Brick; CampaignNo., CampaignName, ConservationTopic, Status, ReachCount)
        {
        }
    }
}
