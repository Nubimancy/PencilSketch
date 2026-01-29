namespace Nubimancy.Exhibition.Facility;

tableextension 82010 "Resource Extension" extends Resource
{
    fields
    {
        field(82000; "Facility Code"; Code[20])
        {
            Caption = 'Facility Code';
            ToolTip = 'Specifies the facility code associated with this resource.';
            DataClassification = CustomerContent;
            TableRelation = "Facility Profile".Code;
        }
        field(82001; "Booking Conflict Check"; Boolean)
        {
            Caption = 'Booking Conflict Check';
            ToolTip = 'Specifies whether to check for booking conflicts when scheduling this resource.';
            DataClassification = CustomerContent;
        }
        field(82002; "Capability Tags"; Text[250])
        {
            Caption = 'Capability Tags';
            ToolTip = 'Specifies tags describing the capabilities or specializations of this resource.';
            DataClassification = CustomerContent;
        }
    }
}
