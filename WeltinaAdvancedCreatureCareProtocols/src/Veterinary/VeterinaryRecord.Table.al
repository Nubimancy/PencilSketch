namespace Nubimancy.CreatureCare.Veterinary;

using Microsoft.Projects.Resources;
using Nubimancy.CreatureCare.Species;

table 56005 "Veterinary Record"
{
    Caption = 'Veterinary Record';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for this veterinary record.';
            AutoIncrement = true;
        }
        field(2; "Resource No."; Code[20])
        {
            Caption = 'Resource No.';
            ToolTip = 'Specifies the resource number of the creature.';
            TableRelation = Resource."No.";
        }
        field(3; "Species Code"; Code[20])
        {
            Caption = 'Species Code';
            ToolTip = 'Specifies the species of the creature.';
            TableRelation = "Species Profile"."Species Code";
        }
        field(10; "Examination Date"; Date)
        {
            Caption = 'Examination Date';
            ToolTip = 'Specifies the date of the veterinary examination.';
        }
        field(11; "Examination Type"; Text[100])
        {
            Caption = 'Examination Type';
            ToolTip = 'Specifies the type of examination (routine, emergency, pre-breeding, etc.).';
        }
        field(12; "Veterinarian"; Text[100])
        {
            Caption = 'Veterinarian';
            ToolTip = 'Specifies the veterinarian who conducted the examination.';
        }
        field(20; "Diagnosis"; Text[250])
        {
            Caption = 'Diagnosis';
            ToolTip = 'Specifies the diagnosis from the examination.';
        }
        field(21; "Treatment Plan"; Text[250])
        {
            Caption = 'Treatment Plan';
            ToolTip = 'Specifies the treatment plan prescribed.';
        }
        field(22; "Treatment Status"; Text[50])
        {
            Caption = 'Treatment Status';
            ToolTip = 'Specifies the current status of the treatment (active, completed, ongoing).';
        }
        field(30; "Follow-up Date"; Date)
        {
            Caption = 'Follow-up Date';
            ToolTip = 'Specifies the scheduled follow-up date.';
        }
        field(31; "Follow-up Notes"; Text[250])
        {
            Caption = 'Follow-up Notes';
            ToolTip = 'Specifies any notes for the follow-up appointment.';
        }
        field(40; "Medical Clearance Granted"; Boolean)
        {
            Caption = 'Medical Clearance Granted';
            ToolTip = 'Specifies whether medical clearance was granted.';
        }
        field(41; "Clearance Type"; Text[100])
        {
            Caption = 'Clearance Type';
            ToolTip = 'Specifies what the clearance covers (breeding, visitor interaction, transport).';
        }
        field(42; "Clearance Expiry Date"; Date)
        {
            Caption = 'Clearance Expiry Date';
            ToolTip = 'Specifies when the medical clearance expires.';
        }
        field(50; "Specialist Referral"; Boolean)
        {
            Caption = 'Specialist Referral';
            ToolTip = 'Specifies whether a specialist referral was made.';
        }
        field(51; "Specialist Name"; Text[100])
        {
            Caption = 'Specialist Name';
            ToolTip = 'Specifies the name of the specialist referred to.';
        }
        field(52; "Referral Notes"; Text[250])
        {
            Caption = 'Referral Notes';
            ToolTip = 'Specifies notes for the specialist referral.';
        }
        field(60; "Health Status After"; Enum "Health Status")
        {
            Caption = 'Health Status After';
            ToolTip = 'Specifies the health status after the examination.';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(ResourceIdx; "Resource No.", "Examination Date")
        {
        }
        key(FollowUpIdx; "Follow-up Date")
        {
        }
    }
}
