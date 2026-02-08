namespace Nubimancy.MultiPlanar.Quality;

/// <summary>
/// Represents the quality grade assigned to dimensional work center products based on test results.
/// </summary>
enum 59005 QualityGrade
{
    Extensible = true;
    Caption = 'Quality Grade';

    /// <summary>
    /// No quality grade assigned.
    /// </summary>
    value(0; " ")
    {
        Caption = ' ';
    }
    /// <summary>
    /// Premium quality grade.
    /// </summary>
    value(1; Premium)
    {
        Caption = 'Premium';
    }
    /// <summary>
    /// Standard quality grade.
    /// </summary>
    value(2; Standard)
    {
        Caption = 'Standard';
    }
    /// <summary>
    /// Economy quality grade.
    /// </summary>
    value(3; Economy)
    {
        Caption = 'Economy';
    }
    /// <summary>
    /// Product failed quality testing and is rejected.
    /// </summary>
    value(4; Rejected)
    {
        Caption = 'Rejected';
    }
}
