namespace Nubimancy.ArcaneScroll.Climate;

using Microsoft.Inventory.Location;

tableextension 51001 LocationExt-ArcaneScroll extends Location
{
    fields
    {
        field(51000; PTEClimateZoneCode; Code[20])
        {
            Caption = 'Climate Zone Code';
            ToolTip = 'Specifies the climate zone for this location. If blank, inherits from the city or realm.';
            DataClassification = CustomerContent;
            TableRelation = "Climate Zone".Code;
        }
    }
}
