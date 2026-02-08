namespace Nubimancy.SportsBroadcasting.Promotion;

using Nubimancy.CoreFoundation.Geographic;

tableextension 55101 CitySportsBroadcastExt extends City
{
    fields
    {
        field(55000; ArenaPromotionPreference; Text[250])
        {
            Caption = 'Arena Promotion Preference';
            ToolTip = 'Specifies the preferred promotion style and channels for this city''s arena.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(55001; CulturalCalendarNotes; Text[2048])
        {
            Caption = 'Cultural Calendar Notes';
            ToolTip = 'Specifies cultural calendar events that affect promotional timing (mourning periods, festivals, etc.).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(55002; MourningPeriodEndDate; Date)
        {
            Caption = 'Mourning Period End Date';
            ToolTip = 'Specifies the end date of any active mourning period during which promotions are restricted.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(55003; FestivalStartDate; Date)
        {
            Caption = 'Festival Start Date';
            ToolTip = 'Specifies the start date of the next cultural festival to align promotions with.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(55004; FestivalEndDate; Date)
        {
            Caption = 'Festival End Date';
            ToolTip = 'Specifies the end date of the next cultural festival.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(55005; HasActiveArena; Boolean)
        {
            Caption = 'Has Active Arena';
            ToolTip = 'Specifies whether this city has an active tournament arena.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(55006; PreferredBroadcastChannel; Option)
        {
            Caption = 'Preferred Broadcast Channel';
            ToolTip = 'Specifies the preferred broadcast channel for this city.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            OptionMembers = " ","Scroll Network","Magical Communication","Tavern Announcement","Portal Broadcast";
            OptionCaption = ' ,Scroll Network,Magical Communication,Tavern Announcement,Portal Broadcast';
        }
    }
}
