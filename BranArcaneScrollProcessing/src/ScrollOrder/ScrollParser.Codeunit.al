namespace Nubimancy.ArcaneScroll.ScrollOrder;

codeunit 51003 "Scroll Parser"
{
    Caption = 'Scroll Parser';

    var
        ParseErrorMsg: Label 'Failed to parse scroll content. Error: %1. The scroll has been flagged for manual review.', Comment = '%1 = Error description';
        ScrollProcessedMsg: Label 'Scroll order %1 processed successfully. Item: %2, Quantity: %3.', Comment = '%1 = Entry No., %2 = Item, %3 = Qty';
        BackorderMsg: Label 'Order confirmed. %1 units available immediately, %2 units backordered.', Comment = '%1 = Available, %2 = Backordered';
        FullOrderMsg: Label 'Order confirmed. Full quantity available.';

    procedure ProcessIncomingScroll(ScrollContent: Text[2048]; SenderSignature: Text[250])
    var
        ScrollOrder: Record "Scroll Order";
        ScrollAuthenticator: Codeunit "Scroll Authenticator";
    begin
        ScrollOrder.Init();
        ScrollOrder."Scroll Received Date" := Today();
        ScrollOrder."Scroll Received Time" := Time();
        ScrollOrder."Scroll Content" := ScrollContent;
        ScrollOrder."Sender Signature" := SenderSignature;
        ScrollOrder."Order Status" := ScrollOrder."Order Status"::Received;

        ParseScrollContent(ScrollOrder);
        ScrollAuthenticator.AuthenticateScroll(ScrollOrder);

        ScrollOrder.Insert(true);

        if ScrollOrder."Auth. Status" = ScrollOrder."Auth. Status"::Authenticated then
            ProcessAuthenticatedOrder(ScrollOrder);
    end;

    local procedure ParseScrollContent(var ScrollOrder: Record "Scroll Order")
    begin
        // Parse the scroll content to extract order details
        // In production this would parse structured scroll format
        // Graceful error recovery for malformed content
        if ScrollOrder."Scroll Content" = '' then begin
            ScrollOrder."Order Status" := ScrollOrder."Order Status"::"Pending Manual Review";
            exit;
        end;

        // Extract sender info, item details, quantities from scroll content
        // Placeholder for actual parsing logic
        ExtractSenderFromContent(ScrollOrder);
        ExtractItemFromContent(ScrollOrder);
        ExtractQuantityFromContent(ScrollOrder);
    end;

    local procedure ExtractSenderFromContent(var ScrollOrder: Record "Scroll Order")
    begin
        // Extract sender code from scroll content structure
        // Production implementation would parse actual scroll format
    end;

    local procedure ExtractItemFromContent(var ScrollOrder: Record "Scroll Order")
    begin
        // Extract item number and description from scroll content
        // Production implementation would parse actual scroll format
    end;

    local procedure ExtractQuantityFromContent(var ScrollOrder: Record "Scroll Order")
    begin
        // Extract requested quantity from scroll content
        // Production implementation would parse actual scroll format
    end;

    procedure ProcessAuthenticatedOrder(var ScrollOrder: Record "Scroll Order")
    var
        AvailableQty: Decimal;
    begin
        ScrollOrder."Order Status" := ScrollOrder."Order Status"::Processing;
        ScrollOrder.Modify();

        AvailableQty := GetAvailableQuantity(ScrollOrder."Item No.");
        ScrollOrder."Available Quantity" := AvailableQty;

        if AvailableQty >= ScrollOrder."Requested Quantity" then begin
            ScrollOrder."Order Status" := ScrollOrder."Order Status"::Completed;
            ScrollOrder."Response Content" := CopyStr(FullOrderMsg, 1, 2048);
        end else begin
            ScrollOrder."Order Status" := ScrollOrder."Order Status"::Backorder;
            ScrollOrder."Response Content" := CopyStr(
                StrSubstNo(BackorderMsg,
                    AvailableQty,
                    ScrollOrder."Requested Quantity" - AvailableQty),
                1, 2048);
        end;

        ScrollOrder."Processed By" := CopyStr(UserId(), 1, 50);
        ScrollOrder."Processed Date" := Today();
        ScrollOrder.Modify();

        SendScrollResponse(ScrollOrder);
    end;

    local procedure GetAvailableQuantity(ItemNo: Code[20]): Decimal
    var
        Item: Record Item;
    begin
        if not Item.Get(ItemNo) then
            exit(0);
        Item.CalcFields(Inventory);
        exit(Item.Inventory);
    end;

    local procedure SendScrollResponse(var ScrollOrder: Record "Scroll Order")
    begin
        // Integration with Nimbus Core Communication Hub
        // Send response scroll back to sender
        ScrollOrder."Response Sent" := true;
        ScrollOrder.Modify();
    end;
}
