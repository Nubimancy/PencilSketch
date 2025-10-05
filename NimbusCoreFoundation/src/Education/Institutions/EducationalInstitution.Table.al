namespace Nimbus.CoreFoundation.Education.Institutions;

using Nimbus.CoreFoundation.Cities.Management;

/// <summary>
/// Educational Institution - represents schools, academies, and research centers
/// </summary>
table 80008 EducationalInstitution
{
    Caption = 'Educational Institution';
    DataClassification = CustomerContent;
    LookupPageId = EducationalInstitutionList;
    DrillDownPageId = EducationalInstitutionList;

    fields
    {
        field(1; Code; Code[20])
        {
            Caption = 'Institution Code';
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(2; Name; Text[100])
        {
            Caption = 'Institution Name';
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(10; CityCode; Code[20])
        {
            Caption = 'City Code';
            DataClassification = CustomerContent;
            TableRelation = City;
        }
        field(11; InstitutionType; Option)
        {
            Caption = 'Institution Type';
            DataClassification = CustomerContent;
            OptionMembers = Academy,University,ResearchCenter,TrainingFacility,School,Library;
            OptionCaption = 'Academy,University,Research Center,Training Facility,School,Library';
        }
        field(20; SpecializationArea; Text[100])
        {
            Caption = 'Specialization Area';
            DataClassification = CustomerContent;
        }
        field(21; AccreditationLevel; Option)
        {
            Caption = 'Accreditation Level';
            DataClassification = CustomerContent;
            OptionMembers = " ",Regional,National,Continental,Interrealm;
            OptionCaption = ' ,Regional,National,Continental,Inter-realm';
        }
        field(30; DirectorName; Text[100])
        {
            Caption = 'Director Name';
            DataClassification = CustomerContent;
        }
        field(31; ContactEmail; Text[80])
        {
            Caption = 'Contact Email';
            DataClassification = CustomerContent;
            ExtendedDatatype = EMail;
        }
        field(32; ContactPhone; Text[30])
        {
            Caption = 'Contact Phone';
            DataClassification = CustomerContent;
            ExtendedDatatype = PhoneNo;
        }
        field(40; StudentCapacity; Integer)
        {
            Caption = 'Student Capacity';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(41; CurrentEnrollment; Integer)
        {
            Caption = 'Current Enrollment';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(50; EstablishedDate; Date)
        {
            Caption = 'Established Date';
            DataClassification = CustomerContent;
        }
        field(51; PartnershipStartDate; Date)
        {
            Caption = 'Partnership Start Date';
            DataClassification = CustomerContent;
        }
        field(52; PartnershipStatus; Option)
        {
            Caption = 'Partnership Status';
            DataClassification = CustomerContent;
            OptionMembers = " ",Active,Pending,Suspended,Inactive;
            OptionCaption = ' ,Active,Pending,Suspended,Inactive';
        }
        field(100; Blocked; Boolean)
        {
            Caption = 'Blocked';
            DataClassification = CustomerContent;
        }
        field(101; LastModifiedDateTime; DateTime)
        {
            Caption = 'Last Modified Date Time';
            DataClassification = CustomerContent;
            Editable = false;
        }
    }

    keys
    {
        key(PK; Code)
        {
            Clustered = true;
        }
        key(City; CityCode, InstitutionType)
        {
        }
        key(Partnership; PartnershipStatus, PartnershipStartDate)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; Code, Name, CityCode, InstitutionType)
        {
        }
        fieldgroup(Brick; Code, Name)
        {
        }
    }

    trigger OnInsert()
    begin
        LastModifiedDateTime := CurrentDateTime();
    end;

    trigger OnModify()
    begin
        LastModifiedDateTime := CurrentDateTime();
    end;
}
