namespace Nubimancy.PatronAuction.Patronage;

/// <summary>
/// Records a named enclosure or conservation programme linked to a specific patron sponsorship.
/// Patrons at appropriate tiers can sponsor an individual enclosure and receive naming rights,
/// exclusive access, and periodic impact reporting for that programme.
/// </summary>
table 57041 NamedEnclosureSponsorship
{
    Caption = 'Named Enclosure Sponsorship';
    DataClassification = CustomerContent;

    fields
    {
        field(1; SponsorshipNo; Code[20])
        {
            Caption = 'Sponsorship No.';
            ToolTip = 'Specifies the unique identifier for this named enclosure sponsorship.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(2; PatronNo; Code[20])
        {
            Caption = 'Patron No.';
            ToolTip = 'Specifies the customer number of the sponsoring patron.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Customer."No.";
        }
        field(3; PatronName; Text[100])
        {
            Caption = 'Patron Name';
            ToolTip = 'Specifies the name of the patron (calculated from the Customer record).';
            ApplicationArea = All;
            FieldClass = FlowField;
            CalcFormula = lookup(Customer.Name where("No." = field(PatronNo)));
            Editable = false;
        }
        field(4; EnclosureCode; Code[20])
        {
            Caption = 'Enclosure Code';
            ToolTip = 'Specifies the code of the physical enclosure being sponsored.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(5; ProgrammeDescription; Text[250])
        {
            Caption = 'Programme Description';
            ToolTip = 'Specifies the description of the conservation programme associated with this enclosure sponsorship.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(6; SponsorshipAmount; Decimal)
        {
            Caption = 'Sponsorship Amount';
            ToolTip = 'Specifies the total monetary amount committed to this sponsorship.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(7; NamingRightsText; Text[100])
        {
            Caption = 'Naming Rights Text';
            ToolTip = 'Specifies the patron-chosen name to display on the enclosure (e.g., "Lady Silverwind Phoenix Sanctuary").';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(8; TermStart; Date)
        {
            Caption = 'Term Start';
            ToolTip = 'Specifies the date on which the sponsorship term begins.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(9; TermEnd; Date)
        {
            Caption = 'Term End';
            ToolTip = 'Specifies the date on which the sponsorship term expires.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(10; Status; Enum SponsorshipStatus)
        {
            Caption = 'Status';
            ToolTip = 'Specifies the current status of the sponsorship (Active, Pending, Expired, etc.).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; SponsorshipNo)
        {
            Clustered = true;
        }
        key(PatronKey; PatronNo, EnclosureCode)
        {
        }
        key(EnclosureKey; EnclosureCode, TermStart)
        {
        }
    }
}
