namespace Nimbus.Exhibition.Patronage;

using Nimbus.Exhibition.Patronage;

page 82030 PatronList
{
    Caption = 'Patrons';
    PageType = List;
    SourceTable = Patron;
    CardPageId = PatronCard;
    ApplicationArea = All;
    UsageCategory = Lists;
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(No; Rec.No)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the patron number.';
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the patron name.';
                }
                field(PatronType; Rec.PatronType)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of patron.';
                }
                field(PatronTier; Rec.PatronTier)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the patron tier level.';
                }
                field(TotalContributions; Rec.TotalContributions)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies total contributions amount.';
                }
                field(Active; Rec.Active)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the patron is active.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Links; Links)
            {
                ApplicationArea = All;
            }
            systempart(Notes; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Contributions)
            {
                ApplicationArea = All;
                Caption = 'Contributions';
                Image = Entries;
                RunObject = page PatronageContributionList;
                RunPageLink = PatronNo = field(No);
                ToolTip = 'View contributions from this patron.';
            }
        }
        area(Navigation)
        {
            action(Statistics)
            {
                ApplicationArea = All;
                Caption = 'Statistics';
                Image = Statistics;
                ToolTip = 'View statistics for this patron.';
            }
        }
    }
}
