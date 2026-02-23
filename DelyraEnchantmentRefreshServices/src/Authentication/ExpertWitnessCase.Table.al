namespace Nubimancy.EnchantRefresh.Authentication;

table 60035 ExpertWitnessCase
{
    Caption = 'Expert Witness Case';
    DataClassification = CustomerContent;
    DrillDownPageId = ExpertWitnessCaseCard;
    LookupPageId = ExpertWitnessCaseList;

    fields
    {
        field(1; CaseNo; Code[20])
        {
            Caption = 'Case No.';
            ToolTip = 'Specifies the unique number identifying this expert witness case.';
        }
        field(2; DisputeReference; Text[100])
        {
            Caption = 'Dispute Reference';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the external legal or regulatory dispute reference number (e.g., court docket number, guild arbitration reference).';
        }
        field(10; RequestingParty; Text[100])
        {
            Caption = 'Requesting Party';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the legal representative, guild tribunal, or regulatory body requesting Delyra''s expert testimony.';
        }
        field(11; CaseDate; Date)
        {
            Caption = 'Case Date';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the date this expert witness case was opened.';
        }
        field(12; ClosedDate; Date)
        {
            Caption = 'Closed Date';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the date this expert witness case was closed.';
        }
        field(20; TestimonyStatus; Enum TestimonyStatus)
        {
            Caption = 'Testimony Status';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the current stage of testimony preparation and delivery for this case.';
        }
        field(30; AgreedFee; Decimal)
        {
            Caption = 'Agreed Fee';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
            ToolTip = 'Specifies the fee agreed for Delyra''s expert witness services on this case.';
        }
        field(31; Invoiced; Boolean)
        {
            Caption = 'Invoiced';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether the agreed fee has been invoiced to the requesting party.';
        }
        field(32; InvoicedDate; Date)
        {
            Caption = 'Invoiced Date';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the date the invoice was raised for this expert witness case.';
        }
        field(40; CaseSummary; Text[2048])
        {
            Caption = 'Case Summary';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies a summary of the dispute and the enchantment questions under examination.';
        }
        field(50; Notes; Text[2048])
        {
            Caption = 'Notes';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies any additional working notes for this expert witness engagement.';
        }
    }

    keys
    {
        key(PK; CaseNo)
        {
            Clustered = true;
        }
        key(StatusKey; TestimonyStatus, CaseDate)
        {
        }
        key(InvoicedKey; Invoiced, TestimonyStatus)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; CaseNo, DisputeReference, RequestingParty, TestimonyStatus)
        {
        }
        fieldgroup(Brick; CaseNo, DisputeReference, TestimonyStatus, AgreedFee)
        {
        }
    }

    /// Marks the case as invoiced and records the invoice date.
    procedure MarkInvoiced()
    var
        AlreadyInvoicedErr: Label 'Expert witness case %1 has already been invoiced.', Comment = '%1 = Case No.';
        NoFeeErr: Label 'An agreed fee must be set before invoicing expert witness case %1.', Comment = '%1 = Case No.';
    begin
        if Rec.Invoiced then
            Error(AlreadyInvoicedErr, Rec.CaseNo);
        if Rec.AgreedFee = 0 then
            Error(NoFeeErr, Rec.CaseNo);

        Rec.Invoiced := true;
        Rec.InvoicedDate := Today();
        Rec.Modify(true);
    end;

    /// Closes the case and records the closed date. Requires testimony to have been given.
    procedure CloseCase()
    var
        NotReadyErr: Label 'Case %1 cannot be closed until testimony has been given or the case has been formally concluded.', Comment = '%1 = Case No.';
    begin
        if not (Rec.TestimonyStatus in [Rec.TestimonyStatus::TestimonyGiven, Rec.TestimonyStatus::StatementSubmitted]) then
            Error(NotReadyErr, Rec.CaseNo);

        Rec.TestimonyStatus := Rec.TestimonyStatus::CaseClosed;
        Rec.ClosedDate := Today();
        Rec.Modify(true);
    end;
}
