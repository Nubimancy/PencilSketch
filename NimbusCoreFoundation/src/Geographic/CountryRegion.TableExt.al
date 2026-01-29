namespace Nubimancy.CoreFoundation.Geographic;

tableextension 80000 "Country/Region Ext" extends "Country/Region"
{
    fields
    {
        field(80000; "Realm Type"; Enum "Realm Type")
        {
            Caption = 'Realm Type';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the political structure of this realm (Kingdom, Republic, City-State, Independent).';
        }
        field(80001; "Climate Zone"; Enum "Climate Zone")
        {
            Caption = 'Climate Zone';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the base climate zone for this realm. Cities and locations inherit this unless overridden locally.';
        }
        field(80002; "Cultural Description"; Text[250])
        {
            Caption = 'Cultural Description';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies a brief description of the cultural characteristics of this realm.';
        }
        field(80003; "Political Status"; Text[100])
        {
            Caption = 'Political Status';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the current political standing or diplomatic status of this realm.';
        }
        field(80004; "Geographic Description"; Text[250])
        {
            Caption = 'Geographic Description';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the primary geographic features of this realm.';
        }
    }
}
