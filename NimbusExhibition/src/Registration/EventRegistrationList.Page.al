namespace Nimbus.Exhibition.Registration;

using Nimbus.Exhibition.Registration;

page 82040 EventRegistrationList
{
    Caption = 'Event Registrations';
    PageType = List;
    SourceTable = EventRegistration;
    ApplicationArea = All;
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(EventNo; Rec.EventNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the event number.';
                }
                field(ParticipantNo; Rec.ParticipantNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the participant number.';
                }
                field(RegistrationDate; Rec.RegistrationDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the registration date.';
                }
                field(RegistrationTime; Rec.RegistrationTime)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the registration time.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the registration status.';
                }
                field(QualificationStatus; Rec.QualificationStatus)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the qualification status.';
                }
                field(PaymentStatus; Rec.PaymentStatus)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the payment status.';
                }
                field(PaymentAmount; Rec.PaymentAmount)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the payment amount.';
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
            action(Confirm)
            {
                ApplicationArea = All;
                Caption = 'Confirm Registration';
                Image = Approve;
                ToolTip = 'Confirm the registration.';

                trigger OnAction()
                begin
                    Rec.Status := Rec.Status::Confirmed;
                    Rec.Modify(true);
                end;
            }
            action(Cancel)
            {
                ApplicationArea = All;
                Caption = 'Cancel Registration';
                Image = Cancel;
                ToolTip = 'Cancel the registration.';

                trigger OnAction()
                begin
                    Rec.Status := Rec.Status::Cancelled;
                    Rec.Modify(true);
                end;
            }
        }
    }
}
