namespace Nubimancy.MultiHabitat.Integration;

using Nubimancy.CoreFoundation.Geographic;

tableextension 58000 "City Ext." extends City
{
    fields
    {
        field(58000; "Educational Institution"; Boolean)
        {
            Caption = 'Educational Institution';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether this city hosts an educational institution for habitat programs.';
        }
        field(58001; "Institution Name"; Text[100])
        {
            Caption = 'Institution Name';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the name of the educational institution in this city.';
        }
        field(58002; "Institution Type"; Text[50])
        {
            Caption = 'Institution Type';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the type of educational institution (e.g., Academy, University, School).';
        }
        field(58010; "Warden Territory Region"; Code[20])
        {
            Caption = 'Warden Territory Region';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the Warden territory region this city belongs to.';
        }
        field(58011; "Warden Outpost"; Boolean)
        {
            Caption = 'Warden Outpost';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether this city serves as a Warden outpost.';
        }
    }
}
