namespace Nubimancy.PortalShop.Gateway;

using Nubimancy.Manufacturing.CustomOrder;

/// <summary>
/// Implements ICustomOrderProcessor for portal delivery validation.
/// Verifies that a custom order is in a valid state for portal delivery
/// processing before finalization is allowed to proceed.
/// </summary>
codeunit 61071 PortalDeliveryProcessor implements ICustomOrderProcessor
{
    /// <summary>
    /// Validates the custom order for portal delivery processing.
    /// Returns false if the order status does not allow portal delivery processing.
    /// </summary>
    procedure ProcessOrder(var CustomOrder: Record CustomOrder): Boolean
    var
        InvalidStatusErr: Label 'Custom order %1 cannot be processed for portal delivery: order status does not allow processing.', Comment = '%1 = Order No.';
    begin
        if CustomOrder."Order Status" = CustomOrder."Order Status"::" " then begin
            Message(InvalidStatusErr, CustomOrder."No.");
            exit(false);
        end;
        exit(true);
    end;

    /// <summary>
    /// Returns the display name for this processor.
    /// </summary>
    procedure GetProcessorName(): Text[50]
    begin
        exit('Portal Delivery');
    end;
}
