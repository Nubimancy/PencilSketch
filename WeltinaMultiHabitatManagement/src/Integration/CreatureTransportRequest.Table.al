namespace Weltina.HabitatManagement.Integration;

/// <summary>
/// Receives inbound creature transport requests from BranMysticalRoutePlanning.
/// Triggers Weltina's warden intake and habitat care preparation workflow.
/// </summary>
table 58023 CreatureTransportRequest
{
    Caption = 'Creature Transport Request';
    DataClassification = CustomerContent;
    LookupPageId = CreatureTransportRequestList;
    DrillDownPageId = CreatureTransportRequestList;

    fields
    {
        field(1; RequestNo; Code[20])
        {
            Caption = 'Request No.';
            ToolTip = 'Specifies the unique identifier for this creature transport request.';
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(2; SourceShipmentNo; Code[20])
        {
            Caption = 'Source Shipment No.';
            ToolTip = 'Specifies the shipment number from BranMysticalRoutePlanning that triggered this request.';
            DataClassification = CustomerContent;
        }
        field(10; SpeciesCode; Code[20])
        {
            Caption = 'Species Code';
            ToolTip = 'Specifies the species of the creature(s) being transported.';
            DataClassification = CustomerContent;
        }
        field(11; Quantity; Decimal)
        {
            Caption = 'Quantity';
            ToolTip = 'Specifies the number of creatures on this shipment.';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            MinValue = 0;
        }
        field(20; OriginLocationCode; Code[10])
        {
            Caption = 'Origin Location Code';
            ToolTip = 'Specifies the departure location.';
            DataClassification = CustomerContent;
            TableRelation = Location.Code;
        }
        field(21; DestinationLocationCode; Code[10])
        {
            Caption = 'Destination Location Code';
            ToolTip = 'Specifies the destination location where creatures will arrive.';
            DataClassification = CustomerContent;
            TableRelation = Location.Code;
        }
        field(30; ExpectedArrival; Date)
        {
            Caption = 'Expected Arrival';
            ToolTip = 'Specifies the date the creatures are expected to arrive at the destination.';
            DataClassification = CustomerContent;
        }
        field(40; CareStatus; Enum CreatureTransportCareStatus)
        {
            Caption = 'Care Status';
            ToolTip = 'Specifies the preparation status for receiving these creatures.';
            DataClassification = CustomerContent;
            InitValue = Received;
        }
        field(50; AssignedWardenNo; Code[20])
        {
            Caption = 'Assigned Warden No.';
            ToolTip = 'Specifies the warden responsible for preparing for this transport arrival.';
            DataClassification = CustomerContent;
        }
        field(60; ReceivedDateTime; DateTime)
        {
            Caption = 'Received DateTime';
            ToolTip = 'Specifies the date and time this request was received from BranMysticalRoutePlanning.';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(70; Notes; Text[250])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies any special care or handling notes for the arriving creatures.';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; RequestNo)
        {
            Clustered = true;
        }
        key(CareStatusKey; CareStatus)
        {
        }
        key(ArrivalKey; ExpectedArrival)
        {
        }
        key(SourceShipmentKey; SourceShipmentNo)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; RequestNo, SpeciesCode, Quantity, ExpectedArrival, CareStatus)
        {
        }
    }
}
