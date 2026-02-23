namespace Nubimancy.MultiHabitat.Consultation;

/// <summary>
/// Records habitat restoration consulting engagements for external clients.
/// Captures the requesting client, ecosystem type, assessment status, lead warden,
/// and recommendations. Enables Weltina to offer habitat restoration consulting as
/// a formal, billable service with trackable deliverables.
/// </summary>
table 58015 HabitatRestorationConsultation
{
    Caption = 'Habitat Restoration Consultation';
    DataClassification = CustomerContent;
    DrillDownPageId = "Habitat Restoration Consultation Card";
    LookupPageId = "Habitat Restoration Consultation Card";

    fields
    {
        field(1; ConsultationNo.; Code[20])
        {
            Caption = 'Consultation No.';
            NotBlank = true;
            ToolTip = 'Specifies the unique consultation number.';
        }
        field(2; ClientNo.; Code[20])
        {
            Caption = 'Client No.';
            TableRelation = Customer."No.";
            ToolTip = 'Specifies the client requesting the habitat restoration consultation.';
        }
        field(3; ClientName; Text[100])
        {
            Caption = 'Client Name';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = lookup(Customer.Name where("No." = field(ClientNo.)));
            ToolTip = 'Specifies the client name derived from the customer record.';
        }
        field(10; EcosystemType; Text[100])
        {
            Caption = 'Ecosystem Type';
            ToolTip = 'Specifies the ecosystem type requiring restoration assessment (e.g., Wetland, Forest, Coral Reef, Grassland).';
        }
        field(11; RequestDate; Date)
        {
            Caption = 'Request Date';
            NotBlank = true;
            ToolTip = 'Specifies the date the consultation was requested by the client.';
        }
        field(20; LeadWardenNo.; Code[20])
        {
            Caption = 'Lead Warden No.';
            ToolTip = 'Specifies the guild member code of the lead warden assigned to this consultation.';
        }
        field(21; LeadWardenName; Text[100])
        {
            Caption = 'Lead Warden Name';
            ToolTip = 'Specifies the name of the lead warden for this consultation.';
        }
        field(30; AssessmentStatus; Enum RestorationAssessmentStatus)
        {
            Caption = 'Assessment Status';
            ToolTip = 'Specifies the current workflow status of this consultation.';
        }
        field(31; DeliveredDate; Date)
        {
            Caption = 'Delivered Date';
            ToolTip = 'Specifies the date the final consultation was delivered to the client.';
        }
        field(40; SiteAddress; Text[250])
        {
            Caption = 'Site Address';
            ToolTip = 'Specifies the address or location description of the habitat site to be assessed.';
        }
        field(50; No.ofRecommendations; Integer)
        {
            Caption = 'No. of Recommendations';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = count("Restoration Recommendation Line" where("Consultation No." = field(ConsultationNo.)));
            ToolTip = 'Specifies the number of recommendation lines for this consultation.';
        }
        field(60; Notes; Text[250])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies any internal notes or background information about this consultation engagement.';
        }
    }

    keys
    {
        key(PK; ConsultationNo.)
        {
            Clustered = true;
        }
        key(ClientKey; ClientNo., AssessmentStatus)
        {
        }
        key(StatusKey; AssessmentStatus)
        {
        }
        key(WardenKey; LeadWardenNo.)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; ConsultationNo., ClientNo., EcosystemType, AssessmentStatus)
        {
        }
        fieldgroup(Brick; ConsultationNo., EcosystemType, AssessmentStatus, RequestDate)
        {
        }
    }
}
