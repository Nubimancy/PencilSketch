namespace Nubimancy.FighterProgression.TrainingCamps;

using Nubimancy.FighterProgression.SkillTranslation;

page 54025 TrainingCampCard
{
    ApplicationArea = All;
    Caption = 'Training Camp Card';
    PageType = Card;
    AboutTitle = 'Manage Arena-Specific Training Camps';
    AboutText = 'Create and schedule arena-specific training camps for fighter development. Register fighters, track capacity, and manage fees. Camps are tied to specific arena environments to build relevant skills.';
    SourceTable = TrainingCamp;
    UsageCategory = Documents;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field(CampNo.; Rec.CampNo.)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the training camp number.';
                }
                field(CampName; Rec.CampName)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the training camp.';
                }
                field(ArenaCode; Rec.ArenaCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the arena environment code for this camp.';
                }
                field(ArenaName; Rec.ArenaName)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the arena name.';
                }
                field(ArenaCompatibility; Rec.ArenaCompatibility)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the arena compatibility type this camp focuses on.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current status of the camp.';
                    StyleExpr = StatusStyle;
                }
            }
            group(Schedule)
            {
                Caption = 'Schedule';

                field(StartDate; Rec.StartDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the camp start date.';
                }
                field(EndDate; Rec.EndDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the camp end date.';
                }
                field(DurationDays; Rec.DurationDays)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the duration in days.';
                }
            }
            group(CapacityAndFees)
            {
                Caption = 'Capacity & Fees';

                field(Capacity; Rec.Capacity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum number of fighters.';
                }
                field(RegisteredCount; Rec.RegisteredCount)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current number of registered fighters.';
                    StyleExpr = CapacityStyle;
                }
                field(PricePerFighter; Rec.PricePerFighter)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the registration fee per fighter.';
                }
                field(CurrencyCode; Rec.CurrencyCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the fee currency.';
                }
            }
            group(Leadership)
            {
                Caption = 'Leadership';

                field(LeadCoachResourceNo.; Rec.LeadCoachResourceNo.)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the lead coach resource number.';
                }
                field(LeadCoachName; Rec.LeadCoachName)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the lead coach name.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    MultiLine = true;
                    ToolTip = 'Specifies the camp program description.';
                }
            }
        }
        area(FactBoxes)
        {
            part(Registrations; TrainingCampRegistrationSubform)
            {
                ApplicationArea = All;
                Caption = 'Registrations';
                SubPageLink = CampNo. = field(CampNo.);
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
            action(RegisterFighter)
            {
                ApplicationArea = All;
                Caption = 'Register Fighter';
                Image = AddAction;
                ToolTip = 'Register a fighter for this training camp after validating capacity.';

                trigger OnAction()
                var
                    BookingEngine: Codeunit TrainingCampBookingEngine;
                begin
                    BookingEngine.RegisterFighter(Rec);
                    CurrPage.Update(false);
                end;
            }
            action(ConfirmCamp)
            {
                ApplicationArea = All;
                Caption = 'Confirm Camp';
                Image = Approve;
                ToolTip = 'Confirm this training camp and lock in registrations.';
                Enabled = Rec.Status = Rec.Status::Open;

                trigger OnAction()
                begin
                    Rec.Validate(Status, Rec.Status::Confirmed);
                    Rec.Modify(true);
                    CurrPage.Update(false);
                end;
            }
            action(CancelCamp)
            {
                ApplicationArea = All;
                Caption = 'Cancel Camp';
                Image = Cancel;
                ToolTip = 'Cancel this training camp.';
                Enabled = Rec.Status <> Rec.Status::Cancelled;

                trigger OnAction()
                begin
                    Rec.Validate(Status, Rec.Status::Cancelled);
                    Rec.Modify(true);
                    CurrPage.Update(false);
                end;
            }
        }
        area(Promoted)
        {
            actionref(RegisterFighterRef; RegisterFighter) { }
            actionref(ConfirmCampRef; ConfirmCamp) { }
        }
    }

    var
        StatusStyle: Text;
        CapacityStyle: Text;

    trigger OnAfterGetRecord()
    begin
        case Rec.Status of
            Rec.Status::Confirmed:
                StatusStyle := 'Favorable';
            Rec.Status::Cancelled:
                StatusStyle := 'Unfavorable';
            else
                StatusStyle := 'Ambiguous';
        end;

        if Rec.RegisteredCount >= Rec.Capacity then
            CapacityStyle := 'Unfavorable'
        else
            if Rec.RegisteredCount >= Round(Rec.Capacity * 0.8, 1) then
                CapacityStyle := 'Ambiguous'
            else
                CapacityStyle := 'Favorable';
    end;
}
