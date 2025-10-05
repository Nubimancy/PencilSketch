namespace Nimbus.Exhibition.Patronage;

using Nimbus.Exhibition.Patronage;
using Nimbus.CoreFoundation.Cities.Management;

page 82031 PatronCard
{
    Caption = 'Patron Card';
    PageType = Card;
    SourceTable = Patron;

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
                field(OrganizationName; Rec.OrganizationName)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the organization name (if applicable).';
                }
            }
            group(Location)
            {
                Caption = 'Location';

                field(CityCode; Rec.CityCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the city code.';
                }
                field(RealmCode; Rec.RealmCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the realm code.';
                }
            }
            group(Contributions)
            {
                Caption = 'Contributions';

                field(TotalContributions; Rec.TotalContributions)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies total contributions amount.';
                    Editable = false;
                }
                field(MembershipStartDate; Rec.MembershipStartDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies membership start date.';
                }
                field(MembershipEndDate; Rec.MembershipEndDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies membership end date.';
                }
                field(AnnualCommitment; Rec.AnnualCommitment)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies annual commitment amount.';
                }
            }
            group(Benefits)
            {
                Caption = 'Benefits';

                field(SpecialAccessRights; Rec.SpecialAccessRights)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies special access rights.';
                    MultiLine = true;
                }
                field(RecognitionPreferences; Rec.RecognitionPreferences)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies recognition preferences.';
                    MultiLine = true;
                }
            }
            group(Contact)
            {
                Caption = 'Contact Information';

                field(ContactPerson; Rec.ContactPerson)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the contact person name.';
                }
                field(ContactInformation; Rec.ContactInformation)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies contact information.';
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

                field(Active; Rec.Active)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the patron is active.';
                }
                field(Blocked; Rec.Blocked)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the patron is blocked.';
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
    }
}
