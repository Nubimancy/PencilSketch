namespace Nubimancy.Manufacturing.Quality;

page 83032 "Quality Incident List"
{
    Caption = 'Quality Incident List';
    PageType = List;
    AboutTitle = 'About Quality Incidents';
    AboutText = 'View and manage quality incidents. Use filters to find incidents by production order, checkpoint, severity, or resolution status. Mark incidents as resolved and track resolution details.';
    SourceTable = "Quality Incident";
    UsageCategory = Lists;
    ApplicationArea = All;
    CardPageId = "Quality Incident List";

    layout
    {
        area(Content)
        {
            repeater(Incidents)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique entry number for the quality incident.';
                }
                field("Production Order No."; Rec."Production Order No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the production order number where the incident occurred.';
                }
                field("Checkpoint Code"; Rec."Checkpoint Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the quality checkpoint where the incident was identified.';
                }
                field("Incident Date"; Rec."Incident Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date when the incident occurred.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies a description of the quality incident.';
                }
                field(Severity; Rec.Severity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the severity level of the quality incident.';
                }
                field(Resolved; Rec.Resolved)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the quality incident has been resolved.';
                }
                field(Resolution; Rec.Resolution)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the resolution for the quality incident.';
                }
                field("Resolved Date"; Rec."Resolved Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date when the incident was resolved.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(MarkResolved)
            {
                ApplicationArea = All;
                Caption = 'Mark as Resolved';
                ToolTip = 'Marks the selected incident as resolved.';
                Image = Approve;

                trigger OnAction()
                var
                    AlreadyResolvedErr: Label 'This incident is already marked as resolved.';
                    ErrorInfo: ErrorInfo;
                begin
                    if Rec.Resolved then begin
                        ErrorInfo.Title := 'Incident Already Resolved';
                        ErrorInfo.Message := AlreadyResolvedErr;
                        ErrorInfo.AddAction('View Details', Codeunit::"Quality Control Engine", 'ViewIncidentDetails');
                        Error(ErrorInfo);
                    end;

                    Rec.Resolved := true;
                    Rec."Resolved Date" := Today();
                    Rec.Modify(true);
                    CurrPage.Update(false);
                end;
            }
        }
    }
}
