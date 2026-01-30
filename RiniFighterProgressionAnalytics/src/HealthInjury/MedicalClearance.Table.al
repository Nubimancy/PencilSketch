namespace Nubimancy.FighterProgression.HealthInjury;

using Nubimancy.FighterProgression.FighterProfile;

table 54004 "Medical Clearance"
{
    Caption = 'Medical Clearance';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
            ToolTip = 'Specifies the unique entry number for this medical clearance.';
        }
        field(2; "Fighter Resource No."; Code[20])
        {
            Caption = 'Fighter Resource No.';
            TableRelation = Resource."No.";
            ToolTip = 'Specifies the resource number of the fighter.';
        }
        field(3; "Injury Record Entry No."; Integer)
        {
            Caption = 'Injury Record Entry No.';
            TableRelation = "Injury Record"."Entry No.";
            ToolTip = 'Specifies the related injury record entry number.';
        }
        field(4; "Clearance Date"; Date)
        {
            Caption = 'Clearance Date';
            ToolTip = 'Specifies the date of the clearance decision.';
        }
        field(10; Status; Enum "Clearance Status")
        {
            Caption = 'Status';
            ToolTip = 'Specifies the current clearance status.';
        }
        field(11; "Healer Code"; Code[20])
        {
            Caption = 'Healer Code';
            ToolTip = 'Specifies the code of the healer providing clearance.';
        }
        field(12; "Healer Name"; Text[100])
        {
            Caption = 'Healer Name';
            ToolTip = 'Specifies the name of the healer providing clearance.';
        }
        field(13; "Healer Sign-Off"; Boolean)
        {
            Caption = 'Healer Sign-Off';
            ToolTip = 'Specifies whether the healer has signed off on this clearance.';
        }
        field(14; "Sign-Off Date"; Date)
        {
            Caption = 'Sign-Off Date';
            ToolTip = 'Specifies the date the healer signed off.';
        }
        field(20; "Restriction Description"; Text[250])
        {
            Caption = 'Restriction Description';
            ToolTip = 'Specifies any restrictions applied to the clearance.';
        }
        field(21; "Restricted Arena Codes"; Text[250])
        {
            Caption = 'Restricted Arena Codes';
            ToolTip = 'Specifies arena codes the fighter is restricted from (comma-separated).';
        }
        field(22; "Restriction End Date"; Date)
        {
            Caption = 'Restriction End Date';
            ToolTip = 'Specifies the date arena restrictions expire.';
        }
        field(30; "Review Notes"; Text[250])
        {
            Caption = 'Review Notes';
            ToolTip = 'Specifies notes from the medical review.';
        }
        field(31; "Follow-Up Required"; Boolean)
        {
            Caption = 'Follow-Up Required';
            ToolTip = 'Specifies whether follow-up medical review is required.';
        }
        field(32; "Follow-Up Date"; Date)
        {
            Caption = 'Follow-Up Date';
            ToolTip = 'Specifies the date of the follow-up medical review.';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(Fighter; "Fighter Resource No.", "Clearance Date")
        {
        }
        key(StatusKey; Status)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Entry No.", "Fighter Resource No.", Status, "Clearance Date")
        {
        }
    }
}
