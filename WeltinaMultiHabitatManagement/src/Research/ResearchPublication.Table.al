namespace Nubimancy.MultiHabitat.Research;

table 58010 "Research Publication"
{
    Caption = 'Research Publication';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
            ToolTip = 'Specifies the unique entry number for this publication.';
        }
        field(2; "Project Code"; Code[20])
        {
            Caption = 'Project Code';
            TableRelation = "Research Project".Code;
            ToolTip = 'Specifies the research project this publication belongs to.';
        }
        field(3; Title; Text[250])
        {
            Caption = 'Title';
            ToolTip = 'Specifies the title of the publication.';
        }
        field(10; Authors; Text[250])
        {
            Caption = 'Authors';
            ToolTip = 'Specifies the publication authors.';
        }
        field(11; "Journal Name"; Text[100])
        {
            Caption = 'Journal Name';
            ToolTip = 'Specifies the journal or publication venue.';
        }
        field(20; "Publication Date"; Date)
        {
            Caption = 'Publication Date';
            ToolTip = 'Specifies the publication date.';
        }
        field(21; "Expected Publication Date"; Date)
        {
            Caption = 'Expected Publication Date';
            ToolTip = 'Specifies the expected publication date if not yet published.';
        }
        field(30; Status; Option)
        {
            Caption = 'Status';
            OptionMembers = " ",Draft,Submitted,"Under Review",Accepted,Published,Rejected;
            OptionCaption = ' ,Draft,Submitted,Under Review,Accepted,Published,Rejected';
            ToolTip = 'Specifies the publication status.';
        }
        field(40; Abstract; Text[250])
        {
            Caption = 'Abstract';
            ToolTip = 'Specifies the publication abstract.';
        }
        field(50; "DOI Reference"; Text[100])
        {
            Caption = 'DOI Reference';
            ToolTip = 'Specifies the digital object identifier for this publication.';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(ProjectKey; "Project Code")
        {
        }
        key(DateKey; "Publication Date")
        {
        }
    }
}
