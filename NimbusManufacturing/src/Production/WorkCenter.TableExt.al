namespace Nubimancy.Manufacturing.Production;

tableextension 83020 "Nubimancy Work Center" extends "Work Center"
{
    fields
    {
        field(83020; "Capability Tags"; Text[250])
        {
            Caption = 'Capability Tags';
            ToolTip = 'Specifies the capability tags for this work center, defining what operations it can perform.';
            DataClassification = CustomerContent;
        }
        field(83021; "Maintenance Schedule"; Text[100])
        {
            Caption = 'Maintenance Schedule';
            ToolTip = 'Specifies the maintenance schedule for this work center.';
            DataClassification = CustomerContent;
        }
        field(83022; "Work Center Status"; Enum "Work Center Status")
        {
            Caption = 'Work Center Status';
            ToolTip = 'Specifies the current operational status of the work center (Operational, Maintenance, Offline).';
            DataClassification = CustomerContent;
        }
        field(83023; "Multi Location Support"; Boolean)
        {
            Caption = 'Multi Location Support';
            ToolTip = 'Specifies whether this work center supports operations across multiple locations.';
            DataClassification = CustomerContent;
        }
        field(83024; "Next Maintenance Date"; Date)
        {
            Caption = 'Next Maintenance Date';
            ToolTip = 'Specifies the next scheduled maintenance date for this work center.';
            DataClassification = CustomerContent;
        }
    }
}
