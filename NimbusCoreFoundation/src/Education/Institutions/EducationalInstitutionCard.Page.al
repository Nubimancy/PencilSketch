namespace Nimbus.CoreFoundation.Education.Institutions;

/// <summary>
/// Card page for Educational Institution
/// </summary>
page 80017 EducationalInstitutionCard
{
    Caption = 'Educational Institution Card';
    PageType = Card;
    SourceTable = EducationalInstitution;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';

                field(Code; Rec.Code)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the institution code.';
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the institution name.';
                }
                field(InstitutionType; Rec.InstitutionType)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the institution type.';
                }
                field(CityCode; Rec.CityCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the city where this institution is located.';
                }
            }
            group(Specialization)
            {
                Caption = 'Specialization';

                field(SpecializationArea; Rec.SpecializationArea)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the specialization area.';
                }
                field(AccreditationLevel; Rec.AccreditationLevel)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the accreditation level.';
                }
            }
            group(Contact)
            {
                Caption = 'Contact';

                field(DirectorName; Rec.DirectorName)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the director name.';
                }
                field(ContactEmail; Rec.ContactEmail)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the contact email.';
                }
                field(ContactPhone; Rec.ContactPhone)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the contact phone.';
                }
            }
            group(Capacity)
            {
                Caption = 'Capacity';

                field(StudentCapacity; Rec.StudentCapacity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the student capacity.';
                }
                field(CurrentEnrollment; Rec.CurrentEnrollment)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current enrollment.';
                }
            }
            group(Partnership)
            {
                Caption = 'Partnership';

                field(EstablishedDate; Rec.EstablishedDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the institution was established.';
                }
                field(PartnershipStartDate; Rec.PartnershipStartDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the partnership started.';
                }
                field(PartnershipStatus; Rec.PartnershipStatus)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the partnership status.';
                }
            }
            group(Status)
            {
                Caption = 'Status';

                field(Blocked; Rec.Blocked)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this institution is blocked.';
                }
            }
        }
        area(factboxes)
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
}
