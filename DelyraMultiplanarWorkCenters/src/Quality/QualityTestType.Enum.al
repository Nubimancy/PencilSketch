namespace Nubimancy.MultiPlanar.Quality;

/// <summary>
/// Represents the type of quality test performed on dimensional work center products.
/// </summary>
enum 59004 QualityTestType
{
    Extensible = true;
    Caption = 'Quality Test Type';

    /// <summary>
    /// No test type specified.
    /// </summary>
    value(0; " ")
    {
        Caption = ' ';
    }
    /// <summary>
    /// Test of dimension-specific functionality.
    /// </summary>
    value(1; "Dimension Function")
    {
        Caption = 'Dimension Function';
    }
    /// <summary>
    /// Test of real-world functionality.
    /// </summary>
    value(2; "Real World Function")
    {
        Caption = 'Real World Function';
    }
    /// <summary>
    /// Test of temporal aging characteristics.
    /// </summary>
    value(3; "Temporal Aging")
    {
        Caption = 'Temporal Aging';
    }
    /// <summary>
    /// Test of cross-dimensional stability and function.
    /// </summary>
    value(4; "Cross-Dimensional")
    {
        Caption = 'Cross-Dimensional';
    }
}
