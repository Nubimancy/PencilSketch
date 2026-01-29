namespace Nubimancy.MultiHabitat.Research;

page 58010 "Research Publications"
{
    ApplicationArea = All;
    Caption = 'Research Publications';
    PageType = List;
    SourceTable = "Research Publication";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the entry number.';
                }
                field("Project Code"; Rec."Project Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the research project.';
                }
                field(Title; Rec.Title)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the publication title.';
                }
                field(Authors; Rec.Authors)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the authors.';
                }
                field("Journal Name"; Rec."Journal Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the journal.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the publication status.';
                }
                field("Publication Date"; Rec."Publication Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the publication date.';
                }
                field("Expected Publication Date"; Rec."Expected Publication Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the expected date.';
                }
                field("DOI Reference"; Rec."DOI Reference")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the DOI reference.';
                }
            }
        }
    }
}
