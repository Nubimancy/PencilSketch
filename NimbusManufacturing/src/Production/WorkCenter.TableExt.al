namespace Nubimancy.Manufacturing.Production;

tableextension 83020 NubimancyWorkCenter extends "Work Center"
{
    fields
    {
        field(83020; NIMCapabilityTags; Text[250])
        {
            Caption = 'Capability Tags';
            ToolTip = 'Specifies the capability tags for this work center, defining what operations it can perform.';
            DataClassification = CustomerContent;
        }
        field(83021; NIMMaintenanceSchedule; Text[100])
        {
            Caption = 'Maintenance Schedule';
            ToolTip = 'Specifies the maintenance schedule for this work center.';
            DataClassification = CustomerContent;
        }
        field(83022; NIMWorkCenterStatus; Enum "Work Center Status")
        {
            Caption = 'Work Center Status';
            ToolTip = 'Specifies the current operational status of the work center (Operational, Maintenance, Offline).';
            DataClassification = CustomerContent;
        }
        field(83023; NIMMultiLocationSupport; Boolean)
        {
            Caption = 'Multi Location Support';
            ToolTip = 'Specifies whether this work center supports operations across multiple locations.';
            DataClassification = CustomerContent;
        }
        field(83024; NIMNextMaintenanceDate; Date)
        {
            Caption = 'Next Maintenance Date';
            ToolTip = 'Specifies the next scheduled maintenance date for this work center.';
            DataClassification = CustomerContent;
        }
    }
}
