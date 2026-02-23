namespace Nubimancy.TavernNetwork.LimitedEdition;

using Nubimancy.TavernNetwork.TavernProfile;

table 63009 AllocationWaitlist
{
    Caption = 'Allocation Waitlist';
    DataClassification = CustomerContent;

    fields
    {
        field(1; WaitlistNo.; Code[20])
        {
            Caption = 'Waitlist No.';
            NotBlank = true;
            ToolTip = 'Specifies the unique identifier for this waitlist entry.';
        }
        field(2; AllocationNo.; Code[20])
        {
            Caption = 'Allocation No.';
            TableRelation = LimitedEditionAllocation.AllocationNo.;
            ToolTip = 'Specifies the limited edition allocation this waitlist entry is for.';
        }
        field(3; CustomerNo.; Code[20])
        {
            Caption = 'Customer No.';
            TableRelation = Customer."No.";
            ToolTip = 'Specifies the customer requesting allocation from this limited edition.';
        }
        field(10; RequestedQuantity; Integer)
        {
            Caption = 'Requested Quantity';
            MinValue = 1;
            ToolTip = 'Specifies the number of units the customer has requested.';
        }
        field(11; RequestDate; Date)
        {
            Caption = 'Request Date';
            ToolTip = 'Specifies the date the customer submitted this allocation request.';
        }
        field(12; Position; Integer)
        {
            Caption = 'Position';
            MinValue = 1;
            ToolTip = 'Specifies this entry''s position in the waitlist queue. Lower numbers have higher priority.';
        }
        field(13; Fulfilled; Boolean)
        {
            Caption = 'Fulfilled';
            ToolTip = 'Specifies whether this waitlist request has been fulfilled.';
        }
        field(14; FulfilledQuantity; Integer)
        {
            Caption = 'Fulfilled Quantity';
            MinValue = 0;
            ToolTip = 'Specifies the actual number of units that were fulfilled, which may be less than the requested quantity.';
        }
        field(15; FulfilledDate; Date)
        {
            Caption = 'Fulfilled Date';
            ToolTip = 'Specifies the date on which this waitlist request was fulfilled.';
        }
        field(20; Notes; Text[250])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies any notes or special instructions related to this waitlist entry.';
        }
        field(21; NotificationSent; Boolean)
        {
            Caption = 'Notification Sent';
            ToolTip = 'Specifies whether the customer has been notified that their allocation is ready for fulfilment.';
        }
    }

    keys
    {
        key(PK; WaitlistNo.)
        {
            Clustered = true;
        }
        key(AllocationPosition; AllocationNo., Position)
        {
        }
        key(CustomerAllocation; CustomerNo., AllocationNo.)
        {
        }
        key(FulfilledKey; Fulfilled, AllocationNo.)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; WaitlistNo., AllocationNo., CustomerNo., RequestedQuantity, Position, Fulfilled)
        {
        }
    }
}
