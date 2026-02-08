namespace Nubimancy.Exhibition.Facility;

tableextension 82010 ResourceExtension extends Resource
{
    fields
    {
        field(82000; NIMFacilityCode; Code[20])
        {
            Caption = 'Facility Code';
            ToolTip = 'Specifies the facility code associated with this resource.';
            DataClassification = CustomerContent;
            TableRelation = "Facility Profile".Code;
        }
        field(82001; NIMBookingConflictCheck; Boolean)
        {
            Caption = 'Booking Conflict Check';
            ToolTip = 'Specifies whether to check for booking conflicts when scheduling this resource.';
            DataClassification = CustomerContent;
        }
        field(82002; NIMCapabilityTags; Text[250])
        {
            Caption = 'Capability Tags';
            ToolTip = 'Specifies tags describing the capabilities or specializations of this resource.';
            DataClassification = CustomerContent;
        }
    }
}
