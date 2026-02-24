namespace Nubimancy.MultiHabitat.Intelligence;

/// <summary>
/// List page showing active intelligence subscriptions approaching their renewal date.
/// By default loads subscriptions due for renewal within 30 days; users can adjust
/// the DaysAhead filter using the Set Renewal Window action.
///
/// From this page users can:
///   - See all subscriptions approaching renewal in a single view
///   - Drill through to the full subscription card
///   - Process a renewal for the selected subscription (extends RenewalDate by 12 months)
///   - View the renewal log for audit history
///
/// The page is also the target for the job-queue-driven renewal scan:
///   SubscriptionRenewalEngine.RunScheduledRenewalScan() fires OnRenewalNoticeRequired
///   for each subscription in the window; subscribers to that event can notify clients
///   and direct them to this page for self-service renewal processing.
/// </summary>
page 58030 SubscriptionRenewalList
{
    Caption = 'Subscription Renewals Due';
    PageType = List;
    SourceTable = IntelligenceSubscription;
    CardPageId = IntelligenceSubscriptionCard;
    ApplicationArea = 'Nubimancy-Conservation';
    UsageCategory = Lists;
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Renewals)
            {
                field(SubscriptionNo.; Rec.SubscriptionNo.)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the unique subscription number.';
                }
                field(ClientNo.; Rec.ClientNo.)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the subscribing client.';
                }
                field(ClientName; Rec.ClientName)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the name of the subscribing client.';
                }
                field(SubscriptionTier; Rec.SubscriptionTier)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the intelligence subscription tier.';
                    Style = Strong;
                    StyleExpr = Rec.SubscriptionTier = Rec.SubscriptionTier::Emergency;
                }
                field(RenewalDate; Rec.RenewalDate)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the date this subscription is due for renewal.';
                    Style = Attention;
                    StyleExpr = Rec.RenewalDate <= Today();
                }
                field(StartDate; Rec.StartDate)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the subscription start date.';
                }
                field(ContactName; Rec.ContactName)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the primary contact name at the subscribing organisation.';
                }
                field(ContactEmail; Rec.ContactEmail)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the contact email address for renewal communications.';
                }
                field(CoveredTerritoryCodes; Rec.CoveredTerritoryCodes)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the warden territories covered by this subscription.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Links; Links)
            {
                ApplicationArea = 'Nubimancy-Conservation';
            }
            systempart(Notes; Notes)
            {
                ApplicationArea = 'Nubimancy-Conservation';
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ProcessRenewal)
            {
                Caption = 'Process Renewal';
                Image = Refresh;
                ApplicationArea = 'Nubimancy-Conservation';
                ToolTip = 'Processes a 12-month renewal for the selected subscription, extending its renewal date and creating a renewal log entry.';

                trigger OnAction()
                var
                    RenewalEngine: Codeunit SubscriptionRenewalEngine;
                    SubscriptionCopy: Record IntelligenceSubscription;
                begin
                    if not Confirm(
                        'Process a 12-month renewal for subscription %1 (%2)?',
                        false,
                        Rec.SubscriptionNo.,
                        Rec.ClientName)
                    then
                        exit;

                    SubscriptionCopy.Get(Rec.SubscriptionNo.);
                    RenewalEngine.ProcessRenewal(SubscriptionCopy, 12, false);

                    CurrPage.Update(false);
                    Message(
                        'Subscription %1 renewed. New renewal date: %2.',
                        SubscriptionCopy.SubscriptionNo.,
                        SubscriptionCopy.RenewalDate);
                end;
            }
            action(RunScan)
            {
                Caption = 'Run Renewal Scan';
                Image = Find;
                ApplicationArea = 'Nubimancy-Conservation';
                ToolTip = 'Runs the renewal notice scan for subscriptions due within 30 days. Fires OnRenewalNoticeRequired for each subscription found.';

                trigger OnAction()
                var
                    RenewalEngine: Codeunit SubscriptionRenewalEngine;
                begin
                    RenewalEngine.RunScheduledRenewalScan();
                    CurrPage.Update(false);
                    Message('Renewal scan completed. Renewal notices have been queued for subscriptions due within 30 days.');
                end;
            }
            action(ViewRenewalLog)
            {
                Caption = 'Renewal Log';
                Image = Log;
                ApplicationArea = 'Nubimancy-Conservation';
                ToolTip = 'Opens the renewal log for the selected subscription showing all processed renewals.';
                RunObject = page SubscriptionRenewalLogList;
                RunPageLink = SubscriptionNo. = field(SubscriptionNo.);
            }
            action(SetupJobQueue)
            {
                Caption = 'Create Job Queue Entry';
                Image = Setup;
                ApplicationArea = 'Nubimancy-Conservation';
                ToolTip = 'Creates a Job Queue Entry for the automated subscription renewal scan (codeunit 58008). If an entry already exists no action is taken. Enable and schedule the entry in Job Queue Entries after creation.';

                trigger OnAction()
                var
                    JobQueueEntry: Record "Job Queue Entry";
                begin
                    JobQueueEntry.SetRange("Object Type to Run", JobQueueEntry."Object Type to Run"::Codeunit);
                    JobQueueEntry.SetRange("Object ID to Run", 58008);
                    if not JobQueueEntry.IsEmpty() then begin
                        Message('A Job Queue Entry for the Subscription Renewal Engine (codeunit 58008) already exists.');
                        exit;
                    end;

                    JobQueueEntry.Init();
                    JobQueueEntry.Validate("Object Type to Run", JobQueueEntry."Object Type to Run"::Codeunit);
                    JobQueueEntry.Validate("Object ID to Run", 58008);
                    JobQueueEntry.Description :=
                        CopyStr('Nubimancy: Subscription Renewal Scan', 1, MaxStrLen(JobQueueEntry.Description));
                    JobQueueEntry."Recurring Job" := true;
                    JobQueueEntry."Run on Mondays" := true;
                    JobQueueEntry."Run on Tuesdays" := true;
                    JobQueueEntry."Run on Wednesdays" := true;
                    JobQueueEntry."Run on Thursdays" := true;
                    JobQueueEntry."Run on Fridays" := true;
                    JobQueueEntry."No. of Minutes between Runs" := 1440;
                    JobQueueEntry.Insert(true);
                    Message('Job Queue Entry created for the Subscription Renewal Engine. Open Job Queue Entries to set the start time and enable it.');
                end;
            }
        }
        area(Navigation)
        {
            action(AllSubscriptions)
            {
                Caption = 'All Subscriptions';
                Image = List;
                ApplicationArea = 'Nubimancy-Conservation';
                ToolTip = 'Opens the full intelligence subscription list without the renewal date filter.';
                RunObject = page IntelligenceSubscriptionList;
            }
        }
        area(Promoted)
        {
            actionref(ProcessRenewal_Promoted; ProcessRenewal)
            {
            }
            actionref(RunScan_Promoted; RunScan)
            {
            }
            actionref(ViewRenewalLog_Promoted; ViewRenewalLog)
            {
            }
            actionref(SetupJobQueue_Promoted; SetupJobQueue)
            {
            }
        }
    }

    trigger OnOpenPage()
    begin
        // Default filter: show subscriptions due for renewal within 30 days or already overdue
        Rec.SetRange(Active, true);
        Rec.SetFilter(RenewalDate, '<=%1', CalcDate('<+30D>', Today()));
    end;
}
