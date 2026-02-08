namespace Nubimancy.CommunityEvent.Collaboration;

enum 64011 CostAllocationMethod
{
    Extensible = true;
    Caption = 'Cost Allocation Method';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; WeightBased)
    {
        Caption = 'Weight-Based';
    }
    value(2; VolumeBased)
    {
        Caption = 'Volume-Based';
    }
    value(3; DistanceBased)
    {
        Caption = 'Distance-Based';
    }
    value(4; EqualSplit)
    {
        Caption = 'Equal Split';
    }
    value(5; Custom)
    {
        Caption = 'Custom';
    }
}
