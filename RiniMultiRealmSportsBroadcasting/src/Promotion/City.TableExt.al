namespace Nubimancy.SportsBroadcasting.Promotion;

using Nubimancy.CoreFoundation.Geographic;

tableextension 55101 "City Sports Broadcast Ext" extends City
{
    fields
    {
        field(55000; "Arena Promotion Preference"; Text[250])
        {
            Caption = 'Arena Promotion Preference';
            ToolTip = 'Specifies the preferred promotion style and channels for this city''s arena.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(55001; "Cultural Calendar Notes"; Text[2048])
        {
            Caption = 'Cultural Calendar Notes';
            ToolTip = 'Specifies cultural calendar events that affect promotional timing (mourning periods, festivals, etc.).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(55002; "Mourning Period End Date"; Date)
        {
            Caption = 'Mourning Period End Date';
            ToolTip = 'Specifies the end date of any active mourning period during which promotions are restricted.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(55003; "Festival Start Date"; Date)
        {
            Caption = 'Festival Start Date';
            ToolTip = 'Specifies the start date of the next cultural festival to align promotions with.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(55004; "Festival End Date"; Date)
        {
            Caption = 'Festival End Date';
            ToolTip = 'Specifies the end date of the next cultural festival.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(55005; "Has Active Arena"; Boolean)
        {
            Caption = 'Has Active Arena';
            ToolTip = 'Specifies whether this city has an active tournament arena.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(55006; "Preferred Broadcast Channel"; Option)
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
