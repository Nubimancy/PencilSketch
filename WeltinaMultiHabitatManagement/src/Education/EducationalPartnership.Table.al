namespace Nubimancy.MultiHabitat.Education;

table 58004 "Educational Partnership"
{
    Caption = 'Educational Partnership';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            NotBlank = true;
            ToolTip = 'Specifies the unique code for this partnership.';
        }
        field(2; "Institution Name"; Text[100])
        {
            Caption = 'Institution Name';
            ToolTip = 'Specifies the name of the partner institution.';
        }
        field(3; "Contact Name"; Text[100])
        {
            Caption = 'Contact Name';
            ToolTip = 'Specifies the primary contact at the partner institution.';
        }
        field(10; Status; Enum "Partnership Status")
        {
            Caption = 'Status';
            ToolTip = 'Specifies the current status of the partnership.';
        }
        field(20; "Contract Start Date"; Date)
        {
            Caption = 'Contract Start Date';
            ToolTip = 'Specifies when the partnership contract begins.';
        }
        field(21; "Contract End Date"; Date)
        {
            Caption = 'Contract End Date';
            ToolTip = 'Specifies when the partnership contract ends.';
        }
        field(22; "Max. Visits Per Year"; Integer)
        {
            Caption = 'Max. Visits Per Year';
            MinValue = 0;
            ToolTip = 'Specifies the maximum number of visits allowed per contract year.';
        }
        field(23; "Visits Used"; Integer)
        {
            Caption = 'Visits Used';
            Editable = false;
            MinValue = 0;
            ToolTip = 'Specifies the number of visits used in the current contract year.';
            FieldClass = FlowField;
            CalcFormula = count("Educational Session" where("Partnership Code" = field("Code"), "Session Date" = field("Date Filter")));
        }
        field(24; "Date Filter"; Date)
        {
            Caption = 'Date Filter';
            FieldClass = FlowFilter;
            ToolTip = 'Specifies a date filter for calculating visits used.';
        }
        field(30; "Curriculum Focus"; Text[100])
        {
            Caption = 'Curriculum Focus';
            ToolTip = 'Specifies the curriculum focus agreed in the contract.';
        }
        field(31; "Schedule Frequency"; Text[50])
        {
            Caption = 'Schedule Frequency';
            ToolTip = 'Specifies the agreed schedule frequency (e.g., Monthly, Quarterly).';
        }
        field(40; "City Code"; Code[20])
        {
            Caption = 'City Code';
            ToolTip = 'Specifies the city where the institution is located.';
        }
        field(50; Notes; Text[250])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies additional notes about this partnership.';
        }
    }

    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
        key(StatusKey; Status)
        {
        }
        key(InstitutionKey; "Institution Name")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Code", "Institution Name", Status)
        {
        }
    }
}
