namespace Nimbus.Exhibition.Participants;

using Nimbus.Exhibition.Participants;

page 82001 ParticipantList
{
    Caption = 'Participants';
    PageType = List;
    SourceTable = Participant;
    CardPageId = ParticipantCard;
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
                    ToolTip = 'Specifies the participant number.';
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the participant name.';
                }
                field(ParticipantType; Rec.ParticipantType)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of participant.';
                }
                field(SkillLevel; Rec.SkillLevel)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the skill level (0-10).';
                }
                field(Species; Rec.Species)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the participant species.';
                }
                field(HomeCityCode; Rec.HomeCityCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the home city code.';
                }
                field(Blocked; Rec.Blocked)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the participant is blocked.';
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
            action(EventRegistrations)
            {
                ApplicationArea = All;
                Caption = 'Event Registrations';
                Image = Entries;
                RunObject = page EventRegistrationList;
                RunPageLink = ParticipantNo = field(No);
                ToolTip = 'View event registrations for this participant.';
            }
        }
        area(Navigation)
        {
            action(Statistics)
            {
                ApplicationArea = All;
                Caption = 'Statistics';
                Image = Statistics;
                ToolTip = 'View statistics for this participant.';
            }
        }
    }
}
