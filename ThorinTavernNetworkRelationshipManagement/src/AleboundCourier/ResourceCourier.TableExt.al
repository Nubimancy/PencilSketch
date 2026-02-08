namespace Nubimancy.TavernNetwork.AleboundCourier;

using Nubimancy.TavernNetwork.TavernProfile;

tableextension 63003 ResourceCourierExt extends Resource
{
    fields
    {
        field(63010; PTEIsAleboundCourier; Boolean)
        {
            Caption = 'Is Alebound Courier';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether this resource is an Alebound Courier.';
        }
        field(63011; PTECourierTerritory; Text[250])
        {
            Caption = 'Courier Territory';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the delivery territory assigned to this courier.';
        }
        field(63012; PTECourierCertification; Enum "Courier Certification")
        {
            Caption = 'Courier Certification';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the highest certification level of this courier.';
        }
        field(63013; Avg.RouteLength(Miles); Decimal)
        {
            Caption = 'Avg. Route Length (Miles)';
            DataClassification = CustomerContent;
            DecimalPlaces = 1;
            MinValue = 0;
            ToolTip = 'Specifies the average route length in miles for this courier.';
        }
        field(63014; PTETavernsinTerritory; Integer)
        {
            Caption = 'Taverns in Territory';
            DataClassification = CustomerContent;
            MinValue = 0;
            ToolTip = 'Specifies the number of taverns in this courier territory.';
        }
        field(63015; Cross-TrainedCaravan; Boolean)
        {
            Caption = 'Cross-Trained with Caravan';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether this courier is cross-trained with Bran Caravan Captains.';
        }
        field(63016; CourierOn-TimePct.; Decimal)
        {
            Caption = 'Courier On-Time %';
            DataClassification = CustomerContent;
            DecimalPlaces = 1;
            MinValue = 0;
            MaxValue = 100;
            ToolTip = 'Specifies the lifetime on-time delivery rate for this courier.';
        }
        field(63017; PTEBasePayRate; Decimal)
        {
            Caption = 'Base Pay Rate';
            DataClassification = CustomerContent;
            DecimalPlaces = 2;
            MinValue = 0;
            ToolTip = 'Specifies the base pay rate for this courier.';
        }
    }
}
