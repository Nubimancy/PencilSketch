namespace Nubimancy.MultiHabitat.Campaign;

/// <summary>
/// Subpage for displaying and editing individual outreach activity lines within
/// the ConservationCampaignCard. Allows staff to record each campaign action,
/// its audience reach, outcome, and cost as the campaign progresses.
/// </summary>
page 58018 "Campaign Activity Subpage"
{
    Caption = 'Campaign Activities';
    PageType = ListPart;
    SourceTable = "Campaign Activity";
    ApplicationArea = 'Nubimancy-Conservation';

    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                field(LineNo; Rec.LineNo.)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the line number.';
                }
                field(ActivityDate; Rec.ActivityDate)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the date the activity took place.';
                }
                field(ActivityDescription; Rec.ActivityDescription)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the description of the outreach activity.';
                }
                field(AudienceReached; Rec.AudienceReached)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the number of individuals reached.';
                }
                field(Outcome; Rec.Outcome)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the recorded outcome of this activity.';
                }
                field(ActivityLeadName; Rec.ActivityLeadName)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies who led this activity.';
                }
                field(Cost; Rec.Cost)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the cost incurred for this activity.';
                }
            }
        }
    }
}
