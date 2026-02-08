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
        field(10; DifficultyLevel; Enum RouteDifficultyLevel)
        {
            Caption = 'Difficulty Level';
            ToolTip = 'Specifies the difficulty level category (Easy, Moderate, Difficult, Hazardous, Extreme).';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                // Set default multipliers based on difficulty level
                case "Difficulty Level" of
                    "Difficulty Level"::Easy:
                        begin
                            if "Cost Multiplier" = 0 then
                                "Cost Multiplier" := 1.0;
                            if "Speed Factor" = 0 then
                                "Speed Factor" := 1.0;
                        end;
                    "Difficulty Level"::Moderate:
                        begin
                            if "Cost Multiplier" = 0 then
                                "Cost Multiplier" := 1.25;
                            if "Speed Factor" = 0 then
                                "Speed Factor" := 0.9;
                        end;
                    "Difficulty Level"::Difficult:
                        begin
                            if "Cost Multiplier" = 0 then
                                "Cost Multiplier" := 1.5;
                            if "Speed Factor" = 0 then
                                "Speed Factor" := 0.75;
                        end;
                    "Difficulty Level"::Hazardous:
                        begin
                            if "Cost Multiplier" = 0 then
                                "Cost Multiplier" := 2.0;
                            if "Speed Factor" = 0 then
                                "Speed Factor" := 0.6;
                        end;
                    "Difficulty Level"::Extreme:
                        begin
                            if "Cost Multiplier" = 0 then
                                "Cost Multiplier" := 2.5;
                            if "Speed Factor" = 0 then
                                "Speed Factor" := 0.5;
                        end;
                end;
            end;
        }
        field(11; CostMultiplier; Decimal)
        {
            Caption = 'Cost Multiplier';
            ToolTip = 'Specifies the cost multiplier for routes with this difficulty (Easy=1.0, Moderate=1.25, Difficult=1.5, Hazardous=2.0, Extreme=2.5).';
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
        field(12; SpeedFactor; Decimal)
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
        field(13; SafetyRating; Integer)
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
