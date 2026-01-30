namespace Nubimancy.FighterProgression.CareerTransition;

using Nubimancy.FighterProgression.FighterProfile;

table 54007 "Placement Opportunity"
{
    Caption = 'Placement Opportunity';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
            ToolTip = 'Specifies the unique entry number for this placement opportunity.';
        }
        field(2; "Opportunity Code"; Code[20])
        {
            Caption = 'Opportunity Code';
            ToolTip = 'Specifies the code for this placement opportunity.';
        }
        field(3; Description; Text[250])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the description of the placement opportunity.';
        }
        field(4; "Role Type"; Text[50])
        {
            Caption = 'Role Type';
            ToolTip = 'Specifies the role type (Guard, Trainer, Arena Staff).';
        }
        field(10; "Employer Name"; Text[100])
        {
            Caption = 'Employer Name';
            ToolTip = 'Specifies the name of the employer (e.g., Brans Caravans).';
        }
        field(11; "Employer Code"; Code[20])
        {
            Caption = 'Employer Code';
            ToolTip = 'Specifies the employer code for integration.';
        }
        field(12; Location; Text[100])
        {
            Caption = 'Location';
            ToolTip = 'Specifies the location of the opportunity.';
        }
        field(20; "Route Difficulty"; Text[20])
        {
            Caption = 'Route Difficulty';
            ToolTip = 'Specifies the route difficulty level (for guard roles: Green, Yellow, Red).';
        }
        field(21; Climate; Text[50])
        {
            Caption = 'Climate';
            ToolTip = 'Specifies the climate conditions for the opportunity.';
        }
        field(22; "Contract Duration"; Text[50])
        {
            Caption = 'Contract Duration';
            ToolTip = 'Specifies the contract duration (e.g., 6-month contract).';
        }
        field(23; "Compensation Per Month"; Decimal)
        {
            Caption = 'Compensation Per Month';
            DecimalPlaces = 2;
            ToolTip = 'Specifies the monthly compensation amount.';
        }
        field(24; "Compensation Currency"; Code[10])
        {
            Caption = 'Compensation Currency';
            ToolTip = 'Specifies the compensation currency.';
        }
        field(30; "Required Skill: Endurance"; Enum "Skill Level")
        {
            Caption = 'Required Skill: Endurance';
            ToolTip = 'Specifies the minimum endurance skill level required.';
        }
        field(31; "Required Skill: Perception"; Enum "Skill Level")
        {
            Caption = 'Required Skill: Perception';
            ToolTip = 'Specifies the minimum perception skill level required.';
        }
        field(32; "Required Skill: Combat"; Enum "Skill Level")
        {
            Caption = 'Required Skill: Combat';
            ToolTip = 'Specifies the minimum combat skill level required.';
        }
        field(33; "Required Skill: Leadership"; Enum "Skill Level")
        {
            Caption = 'Required Skill: Leadership';
            ToolTip = 'Specifies the minimum leadership skill level required.';
        }
        field(34; "Required Skill: Teaching"; Enum "Skill Level")
        {
            Caption = 'Required Skill: Teaching';
            ToolTip = 'Specifies the minimum teaching skill level required (for trainer roles).';
        }
        field(40; "Is Open"; Boolean)
        {
            Caption = 'Is Open';
            ToolTip = 'Specifies whether this placement opportunity is currently open.';
        }
        field(41; "Assigned Fighter No."; Code[20])
        {
            Caption = 'Assigned Fighter No.';
            TableRelation = Resource."No.";
            ToolTip = 'Specifies the fighter assigned to this opportunity.';
        }
        field(42; "Assignment Date"; Date)
        {
            Caption = 'Assignment Date';
            ToolTip = 'Specifies the date the fighter was assigned to this opportunity.';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(OpportunityCode; "Opportunity Code")
        {
        }
        key(RoleType; "Role Type", "Is Open")
        {
        }
        key(EmployerKey; "Employer Code")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Opportunity Code", Description, "Role Type", "Employer Name", "Is Open")
        {
        }
    }
}
