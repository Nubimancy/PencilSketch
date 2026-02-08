namespace Nubimancy.MultiPlanar.Scheduling;

using Nubimancy.MultiPlanar.Foundation;

table 59002 TemporalSchedule
{
    Caption = 'Temporal Schedule';
    DataClassification = CustomerContent;

    fields
    {
        field(1; EntryNo.; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the entry number.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(2; ProductionOrderNo.; Code[20])
        {
            Caption = 'Production Order No.';
            ToolTip = 'Specifies the related production order number.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(3; DimensionalWorkCenter; Code[20])
        {
            Caption = 'Dimensional Work Center';
            ToolTip = 'Specifies the dimensional work center assigned to this schedule.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Dimensional Work Center".Code;
        }
        field(10; DimensionStartDateTime; DateTime)
        {
            Caption = 'Dimension Start DateTime';
            ToolTip = 'Specifies the start date/time in pocket dimension time.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(11; DimensionEndDateTime; DateTime)
        {
            Caption = 'Dimension End DateTime';
            ToolTip = 'Specifies the end date/time in pocket dimension time.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(12; DimensionDaysRequired; Decimal)
        {
            Caption = 'Dimension Days Required';
            ToolTip = 'Specifies the total days of work required in pocket dimension time.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 1 : 2;
        }
        field(20; RealWorldStartDate; Date)
        {
            Caption = 'Real World Start Date';
            ToolTip = 'Specifies the start date in real-world calendar time.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(21; RealWorldEndDate; Date)
        {
            Caption = 'Real World End Date';
            ToolTip = 'Specifies the end date in real-world calendar time.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(22; RealWorldDaysRequired; Decimal)
        {
            Caption = 'Real World Days Required';
            ToolTip = 'Specifies the total real-world days calculated from dimension days and acceleration ratio.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 1 : 2;
        }
        field(30; TimeAccelerationRatio; Decimal)
        {
            Caption = 'Time Acceleration Ratio';
            ToolTip = 'Specifies the acceleration ratio used for this schedule calculation.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 1 : 2;
        }
        field(40; AssignedStaffCode; Code[50])
        {
            Caption = 'Assigned Staff Code';
            ToolTip = 'Specifies the staff assigned to this temporal schedule.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(41; StaffRealHoursPerDay; Decimal)
        {
            Caption = 'Staff Real Hours Per Day';
            ToolTip = 'Specifies real-world hours per day the staff works in this schedule.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 1 : 2;
        }
        field(42; StaffRotationDays; Integer)
        {
            Caption = 'Staff Rotation Days';
            ToolTip = 'Specifies the number of real-world days required considering staff rotation limits.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(50; IsCompleted; Boolean)
        {
            Caption = 'Is Completed';
            ToolTip = 'Specifies whether this temporal schedule has been completed.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(51; IsRushOrder; Boolean)
        {
            Caption = 'Is Rush Order';
            ToolTip = 'Specifies whether this is a rush order using temporal acceleration.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(52; RushPremiumMultiplier; Decimal)
        {
            Caption = 'Rush Premium Multiplier';
            ToolTip = 'Specifies the rush premium pricing multiplier.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 1 : 2;
            InitValue = 1;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(ProdOrder; "Production Order No.")
        {
        }
        key(WorkCenter; "Dimensional Work Center", "Is Completed")
        {
        }
    }
}
