# DelyraPortalShopManagement - Wave 1 Build Status

**Date:** 2026-02-23
**Extension:** DelyraPortalShopManagement (Object range: 61,000-61,799)
**Tasks completed:** GAP-012, GAP-027, GAP-047

---

## GAP-012: Pocket Dimension Workshop Tours

**Title:** Add DimensionTour, TourVisitor, and DimensionalAccessSlot tables to DelyraPortalShopManagement

### Files Created

| File | Object | ID | Description |
|------|--------|----|-------------|
| `src/Tours/TourType.Enum.al` | `enum 61003 TourType` | 61003 | Four values: PublicGroupTour, VIPPrivateTour, ScholarAccess, PressVisit |
| `src/Tours/DimensionTour.Table.al` | `table 61007 DimensionTour` | 61007 | Tour header with TourDate, TourTime, TourType, Capacity, ConfirmedVisitors, GuideStaffNo, Status (Open/Confirmed/InProgress/Completed/Cancelled), PricePerVisitor, DurationHours, DimensionZoneCode |
| `src/Tours/TourVisitor.Table.al` | `table 61008 TourVisitor` | 61008 | Visitor registrations; fields: EntryNo (AutoIncrement), TourNo (→ DimensionTour), VisitorName, CustomerNo (→ Customer), VIPTier (Standard/Silver/Gold/Platinum), SpecialRequirements, CheckInStatus, CheckInDateTime, AccessSlotNo (→ DimensionalAccessSlot), RegistrationDate |
| `src/Tours/DimensionalAccessSlot.Table.al` | `table 61009 DimensionalAccessSlot` | 61009 | Access credentials; fields: No., TourNo (→ DimensionTour), AccessStart (DateTime), AccessEnd (DateTime), PortalCredentialCode, Revoked, RevokedDateTime, RevokedReason, IssuedDateTime, DimensionZoneCode |
| `src/Tours/TourBookingWorkflow.Codeunit.al` | `codeunit 61006 TourBookingWorkflow` | 61006 | Handles booking confirmation (capacity enforcement, TourVisitor insert, DimensionalAccessSlot generation), visitor check-in validation, and booking cancellation with access slot revocation |
| `src/Tours/DimensionTourList.Page.al` | `page 61009 DimensionTourList` | 61009 | List page; serves as LookupPageId for DimensionTour; shows tour date, type, capacity, confirmed visitors, status, price; actions for Confirm/Complete/Cancel tour |
| `src/Tours/DimensionTourCard.Page.al` | `page 61010 DimensionTourCard` | 61010 | Card page for DimensionTour; groups: General, Schedule, Capacity & Pricing, Operations; FactBox: TourVisitorSubpage linked by TourNo |
| `src/Tours/TourVisitorSubpage.Page.al` | `page 61011 TourVisitorSubpage` | 61011 | ListPart for visitor registrations shown on DimensionTourCard; displays EntryNo, VisitorName, CustomerNo, VIPTier, CheckInStatus, AccessSlotNo, RegistrationDate; actions: Check In (calls TourBookingWorkflow.CheckInVisitor), Cancel Visitor (calls TourBookingWorkflow.CancelBooking with access slot revocation) |

### Notes
- `TourBookingWorkflow.ConfirmBooking` enforces capacity: if `ConfirmedVisitors >= Capacity` an ErrorInfo error is raised with descriptive title and message.
- Access slot generation calculates `AccessEnd` from `TourTime + (DurationHours * 3600000)` milliseconds. PortalCredentialCode is derived from the slot number (production implementations should use a cryptographic token).
- `DimensionTour.LookupPageId` references the `DimensionTourList` page by caption string `"Dimension Tour List"`.
- `DimensionTourCard.CardPageId` on the list is set to `"Dimension Tour Card"` (caption-based reference) consistent with existing portal shop patterns.
- `TourVisitor.CheckInStatus::CheckedIn` sets `CheckInDateTime` to `CurrentDateTime()` for audit trail.
- Cancelling a visitor revokes the linked `DimensionalAccessSlot` (sets `Revoked = true`, `RevokedDateTime`, `RevokedReason`) and decrements `DimensionTour.ConfirmedVisitors`.

---

## GAP-027: Multi-Dimensional Retail - Staff Consultation Scheduling

**Title:** Add ConsultationAppointment table and appointment list page to DelyraPortalShopManagement

### Files Created

| File | Object | ID | Description |
|------|--------|----|-------------|
| `src/Appointments/ConsultationAppointment.Table.al` | `table 61010 ConsultationAppointment` | 61010 | Appointment entity; fields: No., ShopLocationCode (→ Location), StaffMemberNo, CustomerNo (→ Customer), AppointmentDate, TimeSlot, DurationMinutes (min 15, default 60), Topic, Outcome, Status (Scheduled/Confirmed/Completed/NoShow/Cancelled), CreatedDate, Notes; keys include StaffMemberNo+ShopLocationCode+AppointmentDate+TimeSlot for efficient double-booking queries |
| `src/Appointments/AppointmentAvailabilityChecker.Codeunit.al` | `codeunit 61007 AppointmentAvailabilityChecker` | 61007 | Validates staff member is not double-booked at a location for a given date and time; `IsStaffAvailable` checks time-slot overlap using millisecond arithmetic; `ValidateAppointment` raises ErrorInfo with "Scheduling Conflict" title on conflict; `FindNextAvailableSlot` scans 09:00-18:00 in 30-minute increments |
| `src/Appointments/ConsultationAppointmentList.Page.al` | `page 61012 ConsultationAppointmentList` | 61012 | List page; filterable by ShopLocationCode, StaffMemberNo, AppointmentDate (via BC standard filter bar); status-styled rows; actions: Confirm (calls ValidateAppointment), Complete, No-Show, Cancel, Check Staff Availability (shows available/not-available message); `OnInsertRecord` sets CreatedDate and auto-generates No. with format `CA-000001` |

### Notes
- `AppointmentAvailabilityChecker.TimeSlotOverlaps` uses the standard half-open interval test: overlap exists when `StartA < EndB AND StartB < EndA`. This correctly handles back-to-back appointments (they do not conflict).
- Time arithmetic uses BC's millisecond-based Time arithmetic: `TimeSlot + (DurationMinutes * 60000)`.
- The `ExcludeAppointmentNo` parameter on `IsStaffAvailable` ensures that editing an existing appointment does not flag it as conflicting with itself.
- `ConsultationAppointmentList` serves as `LookupPageId` on `ConsultationAppointment` table so the page is accessible from Customer and Location records.

---

## GAP-047: Hero-Partner Services - Portal Maintenance Contracts

**Title:** Add PortalMaintenanceContract table to DelyraPortalShopManagement supporting third-party hero portal coverage

### Files Created

| File | Object | ID | Description |
|------|--------|----|-------------|
| `src/Contracts/PortalOwnerType.Enum.al` | `enum 61004 PortalOwnerType` | 61004 | Five values: DelyraOwned, HeroPartner, GuildOwned, MunicipalPortal, PrivateClient |
| `src/Contracts/PortalMaintenanceContract.Table.al` | `table 61011 PortalMaintenanceContract` | 61011 | Contract entity; fields: No., PortalOwnerType (Enum PortalOwnerType), PortalOwnerCode, PortalLocationCode (→ Location), GatewayCode (→ Portal Gateway), ContractType (Basic/Standard/Premium/FullService), ServiceLevel (Standard/Priority/Emergency), StartDate, RenewalDate, MonthlyFee, Status (Active/Suspended/Expired/Cancelled), ContactName, Notes; keys include OwnerType+OwnerCode, Location+Status, RenewalDate+Status |
| `src/Contracts/PortalMaintenanceContractList.Page.al` | `page 61013 PortalMaintenanceContractList` | 61013 | List page for browsing contracts by owner type and location; RenewalDate styled Unfavorable when active contract expires within 30 days; Status styled Favorable/Ambiguous/Unfavorable; actions: Activate, Suspend, Renew (advances RenewalDate by 1 year, re-activates), Cancel Contract |

### Notes
- `PortalOwnerCode` is a free-form `Code[20]` rather than a fixed TableRelation because the owner may be a hero (custom entity), guild, municipality, or private customer — each pointing to different source tables. A production extension could add a `TableRelation` switch based on `PortalOwnerType` using `TableRelation` with FILTER conditions if the source tables exist.
- `GatewayCode` uses `TableRelation = "Portal Gateway"` consistent with existing portal infrastructure objects.
- The Renew action uses `CalcDate('<1Y>', Rec.RenewalDate)` to add exactly one year regardless of month boundaries.
- Renewal warning threshold (30 days) is calculated inline on `OnAfterGetRecord` with `CalcDate('<+30D>', Today())`.

---

## Object ID Summary

| ID | Object |
|----|--------|
| enum 61003 | TourType |
| enum 61004 | PortalOwnerType |
| table 61007 | DimensionTour |
| table 61008 | TourVisitor |
| table 61009 | DimensionalAccessSlot |
| table 61010 | ConsultationAppointment |
| table 61011 | PortalMaintenanceContract |
| codeunit 61006 | TourBookingWorkflow |
| codeunit 61007 | AppointmentAvailabilityChecker |
| page 61009 | DimensionTourList |
| page 61010 | DimensionTourCard |
| page 61011 | TourVisitorSubpage |
| page 61012 | ConsultationAppointmentList |
| page 61013 | PortalMaintenanceContractList |

All IDs fall within the allocated range 61,000-61,799 and do not collide with any pre-existing objects (previous high-water mark was table 61006 / enum 61002 / codeunit 61005 / page 61008 / codeunit 61799 reserved).
