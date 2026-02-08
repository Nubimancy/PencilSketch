namespace Nubimancy.SportsBroadcasting.Promotion;

using Nubimancy.Core.Geography;

tableextension 55010 CityExt extends City
{
    fields
    {
        field(55010; ArenaPromotionPreference; Enum "Promotion Preference")
        {
            Caption = 'Arena Promotion Preference';
            ToolTip = 'Specifies the preferred promotion style for this city.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(55011; CulturalEventCalendar; Blob)
        {
            Caption = 'Cultural Event Calendar';
            ToolTip = 'Specifies cultural events and restrictions for promotional timing.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(55012; MourningPeriodActive; Boolean)
        {
            Caption = 'Mourning Period Active';
            ToolTip = 'Specifies whether the city is currently in a mourning period.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(55013; MourningEndDate; Date)
        {
            Caption = 'Mourning End Date';
            ToolTip = 'Specifies when the current mourning period ends.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(55014; PreferredCommunicationChannel; Enum "Broadcast Channel")
        {
            Caption = 'Preferred Communication Channel';
            ToolTip = 'Specifies the preferred communication channel for this city.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }

    procedure GetCulturalCalendar() CalendarText: Text
    var
        InStream: InStream;
    begin
        CalcFields("Cultural Event Calendar");
        "Cultural Event Calendar".CreateInStream(InStream, TextEncoding::UTF8);
        InStream.ReadText(CalendarText);
    end;

    procedure SetCulturalCalendar(CalendarText: Text)
    var
        OutStream: OutStream;
    begin
        Clear("Cultural Event Calendar");
        "Cultural Event Calendar".CreateOutStream(OutStream, TextEncoding::UTF8);
        OutStream.WriteText(CalendarText);
        Modify();
    end;
}
