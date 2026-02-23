namespace Nubimancy.MultiHabitat.Campaign;

/// <summary>
/// Card page for managing a single conservation campaign. Displays the campaign header,
/// linked species and habitat context, and a campaign activity subpage for tracking
/// individual outreach actions. A reach metrics FactBox summarises total audience impact.
/// </summary>
page 58017 "Conservation Campaign Card"
{
    Caption = 'Conservation Campaign';
    PageType = Document;
    SourceTable = "Conservation Campaign";
    ApplicationArea = 'Nubimancy-Conservation';
    UsageCategory = Documents;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field(CampaignNo; Rec.CampaignNo.)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the unique campaign number.';
                }
                field(CampaignName; Rec.CampaignName)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the campaign name.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the current status of this campaign.';
                }
            }
            group(Topic)
            {
                Caption = 'Conservation Context';
                field(ConservationTopic; Rec.ConservationTopic)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the conservation topic this campaign promotes.';
                }
                field(TargetAudience; Rec.TargetAudience)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the intended audience for this campaign.';
                }
                field(Channel; Rec.Channel)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the communication channel used.';
                }
                field(LinkedSpeciesCode; Rec.LinkedSpeciesCode)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the primary species this campaign raises awareness about.';
                }
                field(LinkedHabitatCode; Rec.LinkedHabitatCode)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the primary habitat this campaign raises awareness about.';
                }
            }
            group(Schedule)
            {
                Caption = 'Schedule & Budget';
                field(StartDate; Rec.StartDate)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the campaign start date.';
                }
                field(EndDate; Rec.EndDate)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the campaign end date.';
                }
                field(Budget; Rec.Budget)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the total budget allocated to this campaign.';
                }
            }
            group(Metrics)
            {
                Caption = 'Reach Metrics';
                field(ReachCount; Rec.ReachCount)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    Editable = false;
                    ToolTip = 'Specifies the total audience reached across all campaign activities.';
                }
                field(NoofActivities; Rec."No. of Activities")
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the number of outreach activity lines recorded.';
                }
            }
            group(Internal)
            {
                Caption = 'Notes';
                field(Notes; Rec.Notes)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    MultiLine = true;
                    ToolTip = 'Specifies additional notes about the campaign.';
                }
            }
            part(Activities; "Campaign Activity Subpage")
            {
                ApplicationArea = 'Nubimancy-Conservation';
                SubPageLink = "Campaign No." = field(CampaignNo.);
                Caption = 'Campaign Activities';
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Activate)
            {
                Caption = 'Activate Campaign';
                ApplicationArea = 'Nubimancy-Conservation';
                Image = Start;
                ToolTip = 'Change the campaign status to Active.';

                trigger OnAction()
                begin
                    Rec.Status := 'Active';
                    Rec.Modify(true);
                end;
            }
            action(Complete)
            {
                Caption = 'Complete Campaign';
                ApplicationArea = 'Nubimancy-Conservation';
                Image = Completed;
                ToolTip = 'Change the campaign status to Completed.';

                trigger OnAction()
                begin
                    Rec.Status := 'Completed';
                    Rec.Modify(true);
                end;
            }
        }
    }
}
