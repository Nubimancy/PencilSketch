namespace Nubimancy.EnchantRefresh.Material;

/// <summary>
/// Represents the conservation status of material sources.
/// </summary>
enum 60008 EndangeredStatus
{
    Extensible = true;
    Caption = 'Endangered Status';

    /// <summary>
    /// Material source is not endangered.
    /// </summary>
    value(0; "None")
    {
        Caption = 'None';
    }
    /// <summary>
    /// Material source is on watch list.
    /// </summary>
    value(1; Watch)
    {
        Caption = 'Watch';
    }
    /// <summary>
    /// Material source is limited in availability.
    /// </summary>
    value(2; Limited)
    {
        Caption = 'Limited';
    }
    /// <summary>
    /// Material source is endangered.
    /// </summary>
    value(3; Endangered)
    {
        Caption = 'Endangered';
    }
}
