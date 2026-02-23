namespace Nubimancy.FighterProgression.SecurityConsulting;

table 54018 ThreatAssessmentReport
{
    Caption = 'Threat Assessment Report';
    DataClassification = CustomerContent;

    fields
    {
        field(1; ReportNo.; Code[20])
        {
            Caption = 'Report No.';
            ToolTip = 'Specifies the unique identifier for this threat assessment report.';
        }
        field(2; EngagementNo.; Code[20])
        {
            Caption = 'Engagement No.';
            TableRelation = SecurityConsultingEngagement.EngagementNo.;
            ToolTip = 'Specifies the consulting engagement this report belongs to.';

            trigger OnValidate()
            var
                Engagement: Record SecurityConsultingEngagement;
            begin
                if Engagement.Get(EngagementNo.) then
                    ClientNo. := Engagement.ClientNo.;
            end;
        }
        field(3; ClientNo.; Code[20])
        {
            Caption = 'Client No.';
            TableRelation = Customer."No.";
            ToolTip = 'Specifies the client number, carried from the engagement.';
            Editable = false;
        }
        field(10; AssessmentDate; Date)
        {
            Caption = 'Assessment Date';
            ToolTip = 'Specifies the date this threat assessment was conducted.';
        }
        field(11; ThreatLevel; Option)
        {
            Caption = 'Threat Level';
            OptionMembers = " ",Low,Moderate,High,Critical;
            OptionCaption = ' ,Low,Moderate,High,Critical';
            ToolTip = 'Specifies the overall threat level identified in this assessment.';
        }
        field(20; Findings; Text[250])
        {
            Caption = 'Findings';
            ToolTip = 'Specifies the key findings of the threat assessment.';
        }
        field(21; Recommendations; Text[250])
        {
            Caption = 'Recommendations';
            ToolTip = 'Specifies the recommended security measures based on findings.';
        }
        field(30; Delivered; Boolean)
        {
            Caption = 'Delivered';
            ToolTip = 'Specifies whether this report has been delivered to the client.';
        }
        field(31; DeliveryDate; Date)
        {
            Caption = 'Delivery Date';
            ToolTip = 'Specifies the date the report was delivered to the client.';
        }
        field(32; ClientAcknowledged; Boolean)
        {
            Caption = 'Client Acknowledged';
            ToolTip = 'Specifies whether the client has acknowledged receipt of the report.';
        }
        field(40; Assessor; Text[100])
        {
            Caption = 'Assessor';
            ToolTip = 'Specifies the name of the person who conducted the assessment.';
        }
    }

    keys
    {
        key(PK; ReportNo.)
        {
            Clustered = true;
        }
        key(EngagementKey; EngagementNo., AssessmentDate)
        {
        }
        key(ThreatLevelKey; ThreatLevel)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; ReportNo., EngagementNo., AssessmentDate, ThreatLevel, Delivered)
        {
        }
    }

    trigger OnInsert()
    begin
        if ReportNo. = '' then
            ReportNo. := NoSeriesMgt.GetNextNo('THREAT', WorkDate(), true);
        if AssessmentDate = 0D then
            AssessmentDate := WorkDate();
    end;

    trigger OnModify()
    var
        Engagement: Record SecurityConsultingEngagement;
    begin
        // Sync threat assessment status back to the parent engagement when delivered
        if Delivered and Engagement.Get(EngagementNo.) then begin
            Engagement.ThreatAssessmentStatus := Engagement.ThreatAssessmentStatus::Delivered;
            Engagement.Modify(true);
        end;
    end;

    var
        NoSeriesMgt: Codeunit NoSeriesManagement;
}
