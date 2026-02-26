namespace Nubimancy.MultiPlanar.Stability;

using Nubimancy.Manufacturing.CustomOrder;

/// <summary>
/// Implements ICustomOrderProcessor for dimensional stability validation.
/// Verifies that a custom order is in a valid state for dimensional work center
/// processing before finalization is allowed to proceed.
/// </summary>
codeunit 59071 DimensionalStabilityProcessor implements ICustomOrderProcessor
{
    /// <summary>
    /// Validates the custom order for dimensional stability requirements.
    /// Returns false if the order status prevents dimensional processing.
    /// </summary>
    procedure ProcessOrder(var CustomOrder: Record CustomOrder): Boolean
    var
        InvalidStatusErr: Label 'Custom order %1 cannot be processed for dimensional stability: order status is not valid for processing.', Comment = '%1 = Order No.';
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
        exit('Dimensional Stability');
    end;
}
