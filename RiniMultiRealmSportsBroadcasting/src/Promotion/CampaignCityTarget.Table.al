namespace Nubimancy.SportsBroadcasting.Promotion;

using Nubimancy.Core.Geography;

table 55011 "Campaign City Target"
{
    Caption = 'Campaign City Target';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Campaign No."; Code[20])
        {
            Caption = 'Campaign No.';
            ToolTip = 'Specifies the campaign number.';
            ApplicationArea = All;
            TableRelation = "Promotional Campaign"."Campaign No.";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            ToolTip = 'Specifies the line number.';
            ApplicationArea = All;
        }
        field(10; "City Code"; Code[20])
        {
            Caption = 'City Code';
            ToolTip = 'Specifies the target city code.';
            ApplicationArea = All;
            TableRelation = City."City Code";
        }
        field(11; "City Name"; Text[100])
        {
            Caption = 'City Name';
            ToolTip = 'Specifies the city name.';
            ApplicationArea = All;
        }
        field(20; "Custom Content"; Blob)
        {
            Caption = 'Custom Content';
            ToolTip = 'Specifies city-specific custom content.';
            ApplicationArea = All;
        }
        field(21; "Delayed Distribution"; Boolean)
        {
            Caption = 'Delayed Distribution';
            ToolTip = 'Specifies whether distribution is delayed for this city.';
            ApplicationArea = All;
        }
        field(22; "Distribution Date"; Date)
        {
            Caption = 'Distribution Date';
            ToolTip = 'Specifies the distribution date for this city.';
            ApplicationArea = All;
        }
        field(30; "Cultural Validation Status"; Enum "Cultural Validation Status")
        {
            Caption = 'Cultural Validation Status';
            ToolTip = 'Specifies the cultural validation status for this city.';
            ApplicationArea = All;
        }
        field(31; "Validation Notes"; Text[250])
        {
            Caption = 'Validation Notes';
            ToolTip = 'Specifies validation notes for this city.';
            ApplicationArea = All;
        }
    }

    keys
    {
        key(PK; "Campaign No.", "Line No.")
        {
            Clustered = true;
        }
        key(CityKey; "City Code", "Distribution Date")
        {
        }
    }

    procedure GetCustomContent() ContentText: Text
    var
        InStream: InStream;
    begin
        CalcFields("Custom Content");
        "Custom Content".CreateInStream(InStream, TextEncoding::UTF8);
        InStream.ReadText(ContentText);
    end;

    procedure SetCustomContent(ContentText: Text)
    var
        OutStream: OutStream;
    begin
        Clear("Custom Content");
        "Custom Content".CreateOutStream(OutStream, TextEncoding::UTF8);
        OutStream.WriteText(ContentText);
        Modify();
    end;
}
