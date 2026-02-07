namespace Nubimancy.Supply.Route;

using Nubimancy.Supply.Setup;

/// <summary>
/// Defines route difficulty levels with cost and speed impacts.
/// </summary>
table 81001 RouteDifficulty
{
    Caption = 'Route Difficulty';
    DataClassification = CustomerContent;
    LookupPageId = RouteDifficulty;
    DrillDownPageId = RouteDifficulty;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            ToolTip = 'Specifies the unique code for this route difficulty level.';
            DataClassification = CustomerContent;
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of the route difficulty level.';
            DataClassification = CustomerContent;
        }
        field(10; "Difficulty Level"; Enum RouteDifficultyLevel)
        {
            Caption = 'Difficulty Level';
            ToolTip = 'Specifies the difficulty level category (Green, Yellow, Orange, Red).';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                // Set default multipliers based on difficulty level
                case "Difficulty Level" of
                    "Difficulty Level"::Green:
                        begin
                            if "Cost Multiplier" = 0 then
                                "Cost Multiplier" := 1.0;
                            if "Speed Factor" = 0 then
                                "Speed Factor" := 1.0;
                        end;
                    "Difficulty Level"::Yellow:
                        begin
                            if "Cost Multiplier" = 0 then
                                "Cost Multiplier" := 1.3;
                            if "Speed Factor" = 0 then
                                "Speed Factor" := 0.9;
                        end;
                    "Difficulty Level"::Orange:
                        begin
                            if "Cost Multiplier" = 0 then
                                "Cost Multiplier" := 1.6;
                            if "Speed Factor" = 0 then
                                "Speed Factor" := 0.75;
                        end;
                    "Difficulty Level"::Red:
                        begin
                            if "Cost Multiplier" = 0 then
                                "Cost Multiplier" := 2.0;
                            if "Speed Factor" = 0 then
                                "Speed Factor" := 0.6;
                        end;
                end;
            end;
        }
        field(11; "Cost Multiplier"; Decimal)
        {
            Caption = 'Cost Multiplier';
            ToolTip = 'Specifies the cost multiplier for routes with this difficulty (Green=1.0, Yellow=1.3, Orange=1.6, Red=2.0).';
            DataClassification = CustomerContent;
            MinValue = 0;
            DecimalPlaces = 2 : 2;

            trigger OnValidate()
            var
                CostMultiplierNegativeErr: Label 'Cost Multiplier cannot be negative.';
                ErrorInfo: ErrorInfo;
            begin
                if "Cost Multiplier" < 0 then begin
                    ErrorInfo.Title := 'Invalid Cost Multiplier';
                    ErrorInfo.Message := CostMultiplierNegativeErr;
                    ErrorInfo.AddAction('Edit Route Difficulty', Codeunit::"Shipment Tracking Manager", 'OpenRouteDifficulty');
                    Error(ErrorInfo);
                end;
            end;
        }
        field(12; "Speed Factor"; Decimal)
        {
            Caption = 'Speed Factor';
            ToolTip = 'Specifies the speed factor for routes with this difficulty (1.0 = normal speed, <1.0 = slower).';
            DataClassification = CustomerContent;
            MinValue = 0;
            DecimalPlaces = 2 : 2;

            trigger OnValidate()
            var
                SpeedFactorNegativeErr: Label 'Speed Factor cannot be negative.';
                ErrorInfo: ErrorInfo;
            begin
                if "Speed Factor" < 0 then begin
                    ErrorInfo.Title := 'Invalid Speed Factor';
                    ErrorInfo.Message := SpeedFactorNegativeErr;
                    ErrorInfo.AddAction('Edit Route Difficulty', Codeunit::"Shipment Tracking Manager", 'OpenRouteDifficulty');
                    Error(ErrorInfo);
                end;
            end;
        }
        field(13; "Safety Rating"; Integer)
        {
            Caption = 'Safety Rating';
            ToolTip = 'Specifies the safety rating for this route difficulty (1-10 scale, 10 being safest).';
            DataClassification = CustomerContent;
            MinValue = 1;
            MaxValue = 10;

            trigger OnValidate()
            var
                InvalidSafetyRatingErr: Label 'Safety Rating must be between 1 and 10.';
                ErrorInfo: ErrorInfo;
            begin
                if ("Safety Rating" < 1) or ("Safety Rating" > 10) then begin
                    ErrorInfo.Title := 'Invalid Safety Rating';
                    ErrorInfo.Message := InvalidSafetyRatingErr;
                    ErrorInfo.AddAction('Edit Route Difficulty', Codeunit::"Shipment Tracking Manager", 'OpenRouteDifficulty');
                    Error(ErrorInfo);
                end;
            end;
        }
    }

    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
        key(DifficultyLevel; "Difficulty Level")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Code", Description, "Difficulty Level", "Cost Multiplier")
        {
        }
    }

    trigger OnInsert()
    begin
        TestField(Code);
        TestField(Description);
    end;

    trigger OnModify()
    begin
        TestField(Code);
        TestField(Description);
    end;
}
