namespace Nubimancy.MultiPlanar.Resources;

/// <summary>
/// Represents the type of transit through dimensional work centers.
/// Specifies whether the transit involves materials, staff, or equipment.
/// </summary>
enum 59006 TransitType
{
    Extensible = true;
    Caption = 'Transit Type';

    /// <summary>
    /// No transit type specified.
    /// </summary>
    value(0; " ")
    {
        Caption = ' ';
    }
    /// <summary>
    /// Material transit through dimensional boundaries.
    /// </summary>
    value(1; Material)
    {
        Caption = 'Material';
    }
    /// <summary>
    /// Staff transit through dimensional boundaries.
    /// </summary>
    value(2; Staff)
    {
        Caption = 'Staff';
    }
    /// <summary>
    /// Equipment transit through dimensional boundaries.
    /// </summary>
    value(3; Equipment)
    {
        Caption = 'Equipment';
    }
}
