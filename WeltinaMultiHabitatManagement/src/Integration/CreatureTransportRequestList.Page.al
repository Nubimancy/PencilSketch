namespace Weltina.HabitatManagement.Integration;

/// <summary>
/// List page for warden staff to review, manage, and action inbound creature transport requests
/// received from BranMysticalRoutePlanning.
/// </summary>
page 58024 CreatureTransportRequestList
{
    ApplicationArea = 'Nubimancy-Conservation';
    Caption = 'Creature Transport Requests';
    PageType = List;
    AboutTitle = 'About Creature Transport Requests';
    AboutText = 'These requests are automatically created when BranMysticalRoutePlanning books a shipment with living cargo. Use this list to assign wardens, prepare habitats, and track the care readiness status before creatures arrive.';
    SourceTable = CreatureTransportRequest;
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(RequestNo; Rec.RequestNo)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the unique identifier for this transport request.';
                }
                field(SourceShipmentNo; Rec.SourceShipmentNo)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the originating shipment number from BranMysticalRoutePlanning.';
                }
                field(SpeciesCode; Rec.SpeciesCode)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the species of the creature(s) being transported.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the number of creatures on this shipment.';
                }
                field(OriginLocationCode; Rec.OriginLocationCode)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the departure location.';
                }
                field(DestinationLocationCode; Rec.DestinationLocationCode)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the destination location.';
                }
                field(ExpectedArrival; Rec.ExpectedArrival)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the expected arrival date.';
                }
                field(CareStatus; Rec.CareStatus)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the care preparation status for this transport.';
                    StyleExpr = CareStatusStyle;
                }
                field(AssignedWardenNo; Rec.AssignedWardenNo)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the warden responsible for this transport arrival.';
                }
                field(ReceivedDateTime; Rec.ReceivedDateTime)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies when this request was received.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(MarkReadyToReceive)
            {
                ApplicationArea = 'Nubimancy-Conservation';
                Caption = 'Mark Ready to Receive';
                ToolTip = 'Marks this transport request as fully prepared and ready to receive the arriving creatures.';
                Image = Approve;

                trigger OnAction()
                begin
                    Rec.Validate(CareStatus, Rec.CareStatus::ReadyToReceive);
                    Rec.Modify(true);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';
                actionref(MarkReadyToReceive_Promoted; MarkReadyToReceive) { }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        SetCareStatusStyle();
    end;

    var
        CareStatusStyle: Text;

    local procedure SetCareStatusStyle()
    begin
        case Rec.CareStatus of
            Rec.CareStatus::Received:
                CareStatusStyle := 'Attention';
            Rec.CareStatus::HabitatAssigned:
                CareStatusStyle := 'Ambiguous';
            Rec.CareStatus::CareProtocolPrepared:
                CareStatusStyle := 'Ambiguous';
            Rec.CareStatus::ReadyToReceive:
                CareStatusStyle := 'Favorable';
            Rec.CareStatus::CreaturesArrived:
                CareStatusStyle := 'Favorable';
            Rec.CareStatus::IntakeComplete:
                CareStatusStyle := 'Standard';
            else
                CareStatusStyle := 'Standard';
        end;
    end;
}
