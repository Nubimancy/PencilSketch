namespace Nimbus.Exhibition.Patronage;

using Nimbus.Exhibition.Patronage;

page 82032 PatronageContributionList
{
    Caption = 'Patronage Contributions';
    PageType = List;
    SourceTable = PatronageContribution;
    ApplicationArea = All;
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(EntryNo; Rec.EntryNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the entry number.';
                }
                field(PatronNo; Rec.PatronNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the patron number.';
                }
                field(ContributionDate; Rec.ContributionDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the contribution date.';
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the contribution amount.';
                }
                field(ContributionType; Rec.ContributionType)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of contribution.';
                }
                field(DesignatedPurpose; Rec.DesignatedPurpose)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the designated purpose.';
                }
                field(EventNo; Rec.EventNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the associated event number.';
                }
                field(FacilityCode; Rec.FacilityCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the associated facility code.';
                }
                field(AcknowledgmentSent; Rec.AcknowledgmentSent)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if acknowledgment was sent.';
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
            action(SendAcknowledgment)
            {
                ApplicationArea = All;
                Caption = 'Send Acknowledgment';
                Image = SendMail;
                ToolTip = 'Send acknowledgment to the patron.';

                trigger OnAction()
                begin
                    Rec.AcknowledgmentSent := true;
                    Rec.Modify(true);
                    Message('Acknowledgment marked as sent.');
                end;
            }
        }
    }
}
