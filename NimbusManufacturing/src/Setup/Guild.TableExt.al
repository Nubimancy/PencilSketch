namespace Nubimancy.Manufacturing.Setup;

using Nubimancy.CoreFoundation.Guild;

tableextension 83010 ManufacturingGuild extends Guild
{
    fields
    {
        field(83010; ManufacturingCertificationRequired; Boolean)
        {
            Caption = 'Manufacturing Certification Required';
            DataClassification = CustomerContent;
        }
        field(83011; WorkshopType; Code[20])
        {
            Caption = 'Workshop Type';
            DataClassification = CustomerContent;
        }
    }
}
