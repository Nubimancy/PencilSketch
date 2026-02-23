namespace Nubimancy.TavernNetwork.DeliverySchedule;

using Nubimancy.TavernNetwork.TavernProfile;

table 63006 TavernDeliverySchedule
{
    Caption = 'Tavern Delivery Schedule';
    DataClassification = CustomerContent;
    DrillDownPageId = TavernDeliveryScheduleCard;
    LookupPageId = TavernDeliveryScheduleCard;

    fields
    {
        field(1; ScheduleNo.; Code[20])
        {
            Caption = 'Schedule No.';
            NotBlank = true;
            ToolTip = 'Specifies the unique identifier for this recurring delivery schedule.';
        }
        field(2; TavernNo.; Code[20])
        {
            Caption = 'Tavern No.';
            TableRelation = Customer."No." where("Is Tavern" = const(true));
            ToolTip = 'Specifies the tavern customer this schedule applies to.';
        }
        field(3; TavernName; Text[100])
        {
            Caption = 'Tavern Name';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = lookup(Customer.Name where("No." = field(TavernNo.)));
            ToolTip = 'Specifies the name of the tavern (calculated from the Customer table).';
        }
        field(10; Frequency; Enum DeliveryFrequency)
        {
            Caption = 'Frequency';
            ToolTip = 'Specifies how often recurring deliveries are scheduled for this tavern.';
        }
        field(11; PreferredRouteCode; Code[20])
        {
            Caption = 'Preferred Route Code';
            ToolTip = 'Specifies the preferred delivery route code for this tavern.';
        }
        field(12; NextScheduledDate; Date)
        {
            Caption = 'Next Scheduled Date';
            ToolTip = 'Specifies the date of the next planned delivery to this tavern.';
        }
        field(13; HorizonDays; Integer)
        {
            Caption = 'Horizon Days';
            MinValue = 1;
            InitValue = 30;
            ToolTip = 'Specifies how many days ahead the generator will create forward delivery orders for this schedule.';
        }
        field(20; AleTypesCovered; Text[250])
        {
            Caption = 'Ale Types Covered';
            ToolTip = 'Specifies the ale categories or item codes covered by this recurring schedule, comma-separated.';
        }
        field(21; EstimatedBarrelsPerDelivery; Decimal)
        {
            Caption = 'Estimated Barrels Per Delivery';
            DecimalPlaces = 1;
            MinValue = 0;
            ToolTip = 'Specifies the typical number of barrels delivered per scheduled run.';
        }
        field(30; Active; Boolean)
        {
            Caption = 'Active';
            InitValue = true;
            ToolTip = 'Specifies whether this delivery schedule is active and will be used by the delivery order generator.';
        }
        field(31; Notes; Text[250])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies any additional notes or special instructions for this delivery schedule.';
        }
    }

    keys
    {
        key(PK; ScheduleNo.)
        {
            Clustered = true;
        }
        key(TavernActive; TavernNo., Active)
        {
        }
        key(NextDate; NextScheduledDate, Active)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; ScheduleNo., TavernNo., Frequency, NextScheduledDate, Active)
        {
        }
    }
}
