namespace Nimbus.CoreFoundation.Education.Institutions;

/// <summary>
/// List page for Educational Institutions
/// </summary>
page 80016 EducationalInstitutionList
{
    Caption = 'Educational Institutions';
    PageType = List;
    SourceTable = EducationalInstitution;
    CardPageId = EducationalInstitutionCard;
    UsageCategory = Lists;
    ApplicationArea = All;
    Editable = false;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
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
                field(SpecializationArea; Rec.SpecializationArea)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the specialization area.';
                }
                field(PartnershipStatus; Rec.PartnershipStatus)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the partnership status.';
                }
                field(Blocked; Rec.Blocked)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this institution is blocked.';
                }
            }
        }
    }
}
