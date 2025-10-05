namespace Nimbus.Exhibition.Participants;

using Nimbus.Exhibition.Participants;
using Nimbus.CoreFoundation.Cities.Management;

page 82002 ParticipantCard
{
    Caption = 'Participant Card';
    PageType = Card;
    SourceTable = Participant;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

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
                field(GuildCode; Rec.GuildCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the guild affiliation.';
                }
            }
            group(Skills)
            {
                Caption = 'Skills & Experience';

                field(SkillLevel; Rec.SkillLevel)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the skill level (0-10).';
                }
                field(ExperienceYears; Rec.ExperienceYears)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies years of experience.';
                }
                field(PrimarySkillSet; Rec.PrimarySkillSet)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies primary skills or specialization.';
                    MultiLine = true;
                }
                field(CertificationLevel; Rec.CertificationLevel)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies certification or rank level.';
                }
            }
            group(Characteristics)
            {
                Caption = 'Characteristics';

                field(MagicalAffinity; Rec.MagicalAffinity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies magical affinity type.';
                }
                field(MagicalPotency; Rec.MagicalPotency)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies magical potency level (0-10).';
                }
                field(DietaryRequirements; Rec.DietaryRequirements)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies special dietary needs.';
                }
                field(SpecialHandlingNeeds; Rec.SpecialHandlingNeeds)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies special handling requirements.';
                    MultiLine = true;
                }
            }
            group(Contact)
            {
                Caption = 'Contact Information';

                field(EmergencyContact; Rec.EmergencyContact)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies emergency contact information.';
                }
                field(PreferredCommunication; Rec.PreferredCommunication)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies preferred communication method.';
                }
            }
            group(Status)
            {
                Caption = 'Status';

                field(Blocked; Rec.Blocked)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the participant is blocked.';
                }
                field(LastModifiedDateTime; Rec.LastModifiedDateTime)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the record was last modified.';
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
    }
}
