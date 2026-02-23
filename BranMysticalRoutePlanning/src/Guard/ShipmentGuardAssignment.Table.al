namespace Nubimancy.MysticalRoute.Guard;

using Nubimancy.Supply.Logistics;
using Nubimancy.MysticalRoute.Squad;
using Nubimancy.CoreFoundation.Guild;

/// <summary>
/// Records the defensive complement assigned to a shipment — both personnel and magical protection.
/// Each row links a guild-member guard to a specific shipment with their assigned role and magical
/// defense type. Optionally references a CaravanSquad to trace squad membership of the guard.
/// The full set of rows for a shipment documents its traceable defensive complement.
/// </summary>
table 50024 ShipmentGuardAssignment
{
    Caption = 'Shipment Guard Assignment';
    DataClassification = CustomerContent;
    LookupPageId = ShipmentGuardAssignmentSubpage;
    DrillDownPageId = ShipmentGuardAssignmentSubpage;

    fields
    {
        field(1; AssignmentNo; Code[20])
        {
            Caption = 'Assignment No.';
            ToolTip = 'Specifies the unique identifier for this guard assignment.';
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(10; ShipmentNo; Code[20])
        {
            Caption = 'Shipment No.';
            ToolTip = 'Specifies the shipment this guard is assigned to protect.';
            DataClassification = CustomerContent;
            NotBlank = true;
            TableRelation = "Shipment Header".No.;
        }
        field(20; GuildCode; Code[20])
        {
            Caption = 'Guild Code';
            ToolTip = 'Specifies the guild the assigned guard belongs to.';
            DataClassification = CustomerContent;
            NotBlank = true;
            TableRelation = Guild.Code;
        }
        field(21; GuildMemberNo; Code[20])
        {
            Caption = 'Guild Member No.';
            ToolTip = 'Specifies the guild member acting as guard on this shipment.';
            DataClassification = CustomerContent;
            NotBlank = true;
            TableRelation = "Guild Member"."Member No." where("Guild Code" = field(GuildCode));
        }
        field(30; Role; Text[50])
        {
            Caption = 'Role';
            ToolTip = 'Specifies the guard role for this assignment (e.g. Lead Guard, Scout, Rear Guard, Mage Escort).';
            DataClassification = CustomerContent;
        }
        field(40; MagicalDefenseType; Enum MagicalDefenseType)
        {
            Caption = 'Magical Defense Type';
            ToolTip = 'Specifies the type of magical protection this guard brings to the shipment.';
            DataClassification = CustomerContent;
        }
        field(50; AssignedDate; Date)
        {
            Caption = 'Assigned Date';
            ToolTip = 'Specifies the date this guard was assigned to the shipment.';
            DataClassification = CustomerContent;
        }
        field(60; SquadNo; Code[20])
        {
            Caption = 'Squad No.';
            ToolTip = 'Specifies the caravan squad this guard belongs to, if applicable. Used to trace which squad provided the defensive complement.';
            DataClassification = CustomerContent;
            TableRelation = CaravanSquad.SquadNo;
        }
        field(70; Notes; Text[250])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies additional notes about this guard assignment.';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; AssignmentNo)
        {
            Clustered = true;
        }
        key(ShipmentKey; ShipmentNo)
        {
        }
        key(MemberKey; GuildCode, GuildMemberNo)
        {
        }
        key(SquadKey; SquadNo)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; AssignmentNo, ShipmentNo, GuildMemberNo, Role, MagicalDefenseType, AssignedDate)
        {
        }
    }
}
