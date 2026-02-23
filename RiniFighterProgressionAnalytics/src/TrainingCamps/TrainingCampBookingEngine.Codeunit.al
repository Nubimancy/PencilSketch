namespace Nubimancy.FighterProgression.TrainingCamps;

using Nubimancy.FighterProgression.FighterProfile;

codeunit 54028 TrainingCampBookingEngine
{
    Caption = 'Training Camp Booking Engine';

    /// Registers a fighter for a training camp after validating capacity.
    /// Raises an error if the camp is at capacity or in a non-bookable status.
    procedure RegisterFighter(var Camp: Record TrainingCamp)
    var
        Registration: Record TrainingCampRegistration;
        FighterNo: Code[20];
        FighterResource: Record Resource;
        CampFullErr: Label 'Training camp %1 is at full capacity (%2 fighters).', Comment = '%1=Camp No., %2=Capacity';
        CampNotOpenErr: Label 'Registrations can only be added to camps with status Open or Confirmed.';
        FighterLbl: Label 'Select Fighter';
    begin
        // Validate camp status
        if not (Camp.Status in [Camp.Status::Open, Camp.Status::Confirmed]) then
            Error(CampNotOpenErr);

        // Validate capacity
        Camp.CalcFields(RegisteredCount);
        if Camp.RegisteredCount >= Camp.Capacity then
            Error(CampFullErr, Camp.CampNo., Camp.Capacity);

        // Let user select a fighter
        if Page.RunModal(0, FighterResource) = Action::LookupOK then begin
            FighterNo := FighterResource."No.";
            ConfirmRegistration(Camp, FighterNo, FighterResource.Name);
        end;
    end;

    /// Creates a TrainingCampRegistration record for the given fighter and camp.
    procedure ConfirmRegistration(Camp: Record TrainingCamp; FighterNo: Code[20]; FighterName: Text[100])
    var
        Registration: Record TrainingCampRegistration;
        DuplicateErr: Label 'Fighter %1 is already registered for camp %2.', Comment = '%1=Fighter No., %2=Camp No.';
    begin
        // Check for duplicate registration
        Registration.SetRange(CampNo., Camp.CampNo.);
        Registration.SetRange(FighterNo., FighterNo);
        if not Registration.IsEmpty() then
            Error(DuplicateErr, FighterNo, Camp.CampNo.);

        // Create registration record
        Registration.Init();
        Registration.CampNo. := Camp.CampNo.;
        Registration.FighterNo. := FighterNo;
        Registration.FighterName := FighterName;
        Registration.RegistrationDate := WorkDate();
        Registration.FeeDue := Camp.PricePerFighter;
        Registration.CurrencyCode := Camp.CurrencyCode;
        Registration.AttendanceStatus := Registration.AttendanceStatus::Registered;
        Registration.Insert(true);
    end;

    /// Posts the registration fee as paid, updating FeePaid to match FeeDue.
    procedure PostFeePayment(var Registration: Record TrainingCampRegistration)
    var
        AlreadyPaidErr: Label 'Fee for registration %1 is already fully paid.', Comment = '%1=Registration No.';
    begin
        if Registration.FeePaid >= Registration.FeeDue then
            Error(AlreadyPaidErr, Registration.RegistrationNo.);

        Registration.FeePaid := Registration.FeeDue;
        Registration.AttendanceStatus := Registration.AttendanceStatus::Confirmed;
        Registration.Modify(true);
    end;

    /// Validates that there is remaining capacity before allowing a new registration.
    procedure CheckCapacity(Camp: Record TrainingCamp): Boolean
    begin
        Camp.CalcFields(RegisteredCount);
        exit(Camp.RegisteredCount < Camp.Capacity);
    end;
}
