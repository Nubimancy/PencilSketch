namespace Nimbus.Exhibition.Patronage;

/// <summary>
/// Patronage Contribution - tracks individual donations/contributions
/// </summary>
table 82031 PatronageContribution
{
    Caption = 'Patronage Contribution';
    DataClassification = CustomerContent;

    fields
    {
        field(1; EntryNo; Integer)
        {
            Caption = 'Entry No.';
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(10; PatronNo; Code[20])
        {
            Caption = 'Patron No.';
            DataClassification = CustomerContent;
            TableRelation = Patron;
            NotBlank = true;
        }
        field(11; ContributionDate; Date)
        {
            Caption = 'Contribution Date';
            DataClassification = CustomerContent;
        }
        field(20; Amount; Decimal)
        {
            Caption = 'Amount';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(21; ContributionType; Option)
        {
            Caption = 'Contribution Type';
            DataClassification = CustomerContent;
            OptionMembers = Monetary,InKind,Services,Materials;
            OptionCaption = 'Monetary,In-Kind,Services,Materials';
        }
        field(30; Purpose; Text[250])
        {
            Caption = 'Purpose';
            DataClassification = CustomerContent;
        }
        field(31; Restrictions; Text[250])
        {
            Caption = 'Restrictions';
            DataClassification = CustomerContent;
        }
        field(40; AcknowledgmentSent; Boolean)
        {
            Caption = 'Acknowledgment Sent';
            DataClassification = CustomerContent;
        }
        field(41; AcknowledgmentDate; Date)
        {
            Caption = 'Acknowledgment Date';
            DataClassification = CustomerContent;
        }
        field(50; Notes; Text[250])
        {
            Caption = 'Notes';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; EntryNo)
        {
            Clustered = true;
        }
        key(Patron; PatronNo, ContributionDate)
        {
        }
    }
}
