namespace Nubimancy.MultiHabitat.Intelligence;

/// <summary>
/// List page for browsing generated creature intelligence reports.
/// Shows all WeltinaIntelligenceReport records, filterable by subscription, delivery status,
/// and unusual activity flag. Used by Weltina's team to review report output, mark reports
/// as delivered, and identify subscriptions with unusual creature activity detections.
/// Also used as a subpage part on IntelligenceSubscriptionCard.
/// </summary>
page 58029 IntelligenceReportList
{
    Caption = 'Intelligence Reports';
    PageType = List;
    SourceTable = WeltinaIntelligenceReport;
    ApplicationArea = 'Nubimancy-Conservation';
    UsageCategory = Lists;
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Reports)
            {
                field(ReportNo.; Rec.ReportNo.)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the unique report number.';
                }
                field(SubscriptionNo.; Rec.SubscriptionNo.)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the subscription this report was generated for.';
                }
                field(ClientNo.; Rec.ClientNo.)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the subscribing client.';
                }
                field(SubscriptionTier; Rec.SubscriptionTier)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the subscription tier at time of report generation.';
                }
                field(ReportPeriodStart; Rec.ReportPeriodStart)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the start of the reporting period.';
                }
                field(ReportPeriodEnd; Rec.ReportPeriodEnd)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the end of the reporting period.';
                }
                field(GeneratedDate; Rec.GeneratedDate)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies when this report was generated.';
                }
                field(Delivered; Rec.Delivered)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies whether this report has been delivered to the subscriber.';
                }
                field(UnusualActivityDetected; Rec.UnusualActivityDetected)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies whether unusual creature activity was detected during this period.';
                    Style = Attention;
                    StyleExpr = Rec.UnusualActivityDetected;
                }
                field(UnusualActivitySummary; Rec.UnusualActivitySummary)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies a brief description of the unusual activity detected, if any.';
                }
                field(TerritoryRiskSummary; Rec.TerritoryRiskSummary)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the territory risk level summary for this report period.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(MarkDelivered)
            {
                Caption = 'Mark as Delivered';
                Image = Confirm;
                ApplicationArea = 'Nubimancy-Conservation';
                ToolTip = 'Marks the selected intelligence report as delivered to the subscriber.';

                trigger OnAction()
                var
                    Generator: Codeunit IntelligenceReportGenerator;
                begin
                    if Rec.Delivered then begin
                        Message('Report %1 is already marked as delivered.', Rec.ReportNo.);
                        exit;
                    end;
                    Generator.MarkReportDelivered(Rec);
                    Message('Report %1 marked as delivered on %2.', Rec.ReportNo., Format(Rec.DeliveredDateTime));
                end;
            }
            action(ViewReportContent)
            {
                Caption = 'View Report Content';
                Image = View;
                ApplicationArea = 'Nubimancy-Conservation';
                ToolTip = 'Displays the report content preview for the selected intelligence report.';

                trigger OnAction()
                begin
                    Message('%1', Rec.ReportContentText);
                end;
            }
        }
        area(Promoted)
        {
            actionref(MarkDelivered_Promoted; MarkDelivered)
            {
            }
            actionref(ViewReportContent_Promoted; ViewReportContent)
            {
            }
        }
    }
}
