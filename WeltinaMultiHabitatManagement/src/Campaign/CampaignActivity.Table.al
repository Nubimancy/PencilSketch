namespace Nubimancy.MultiHabitat.Campaign;

/// <summary>
/// Records individual outreach activity instances within a ConservationCampaign.
/// Each line tracks a specific action, its date, outcome, and the audience reached,
/// enabling measurement of cumulative campaign reach and effectiveness.
/// </summary>
table 58018 CampaignActivity
{
    Caption = 'Campaign Activity';
    DataClassification = CustomerContent;

    fields
    {
        field(1; CampaignNo.; Code[20])
        {
            Caption = 'Campaign No.';
            NotBlank = true;
            TableRelation = "Conservation Campaign".CampaignNo.;
            ToolTip = 'Specifies the campaign this activity line belongs to.';
        }
        field(2; LineNo.; Integer)
        {
            Caption = 'Line No.';
            NotBlank = true;
            ToolTip = 'Specifies the line number of this activity within the campaign.';
        }
        field(10; ActivityDate; Date)
        {
            Caption = 'Activity Date';
            NotBlank = true;
            ToolTip = 'Specifies the date on which this outreach activity took place.';
        }
        field(11; ActivityDescription; Text[250])
        {
            Caption = 'Activity Description';
            ToolTip = 'Specifies a description of the outreach activity performed (e.g., school presentation, poster distribution, magical scroll broadcast).';
        }
        field(20; Outcome; Text[250])
        {
            Caption = 'Outcome';
            ToolTip = 'Specifies the recorded outcome or result of this activity (e.g., 120 students engaged, 50 pledges received).';
        }
        field(30; AudienceReached; Integer)
        {
            Caption = 'Audience Reached';
            MinValue = 0;
            ToolTip = 'Specifies the number of individuals directly reached by this activity.';
        }
        field(40; ActivityLeadName; Text[100])
        {
            Caption = 'Activity Lead Name';
            ToolTip = 'Specifies the name of the person or team who led this outreach activity.';
        }
        field(50; Cost; Decimal)
        {
            Caption = 'Cost';
            DecimalPlaces = 2;
            MinValue = 0;
            ToolTip = 'Specifies the cost incurred for this activity.';
        }
    }

    keys
    {
        key(PK; CampaignNo., LineNo.)
        {
            Clustered = true;
        }
        key(DateKey; CampaignNo., ActivityDate)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; CampaignNo., LineNo., ActivityDate, AudienceReached)
        {
        }
    }

    trigger OnInsert()
    begin
        UpdateCampaignReachCount();
    end;

    trigger OnModify()
    begin
        UpdateCampaignReachCount();
    end;

    trigger OnDelete()
    begin
        UpdateCampaignReachCount();
    end;

    local procedure UpdateCampaignReachCount()
    var
        ConservationCampaign: Record "Conservation Campaign";
        ActivityLine: Record "Campaign Activity";
        TotalReach: Integer;
    begin
        if not ConservationCampaign.Get(CampaignNo.) then
            exit;

        ActivityLine.SetRange("Campaign No.", CampaignNo.);
        ActivityLine.SetCurrentKey("Campaign No.");
        if ActivityLine.FindSet() then
            repeat
                TotalReach += ActivityLine."Audience Reached";
            until ActivityLine.Next() = 0;

        ConservationCampaign."Reach Count" := TotalReach;
        ConservationCampaign.Modify();
    end;
}
