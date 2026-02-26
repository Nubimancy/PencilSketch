namespace Nubimancy.EnchantRefresh.Process;

using Nubimancy.Manufacturing.CustomOrder;

/// <summary>
/// Implements ICustomOrderProcessor for enchantment refresh validation.
/// Verifies that a custom order is in a valid state for enchantment refresh
/// processing before finalization is allowed to proceed.
/// </summary>
codeunit 60071 EnchantmentRefreshProcessor implements ICustomOrderProcessor
{
    /// <summary>
    /// Validates the custom order for enchantment refresh processing.
    /// Returns false if the order status does not allow enchantment refresh processing.
    /// </summary>
    procedure ProcessOrder(var CustomOrder: Record CustomOrder): Boolean
    var
        InvalidStatusErr: Label 'Custom order %1 cannot be processed for enchantment refresh: order status does not allow processing.', Comment = '%1 = Order No.';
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
        exit('Enchantment Refresh');
    end;
}
