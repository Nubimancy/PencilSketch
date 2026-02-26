namespace Nubimancy.Manufacturing.CustomOrder;

/// <summary>Default pass-through processor. Always returns true (no special requirements).</summary>
codeunit 83068 StandardOrderProcessor implements ICustomOrderProcessor
{
    procedure ProcessOrder(var CustomOrder: Record CustomOrder): Boolean
    begin
        exit(true);
    end;

    procedure GetProcessorName(): Text[50]
    begin
        exit('Standard');
    end;
}
