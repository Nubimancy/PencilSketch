namespace Nubimancy.PortalShop.Tours;

table 61009 DimensionalAccessSlot
{
    Caption = 'Dimensional Access Slot';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            ToolTip = 'Specifies the unique code for this dimensional access slot.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(2; TourNo; Code[20])
        {
            Caption = 'Tour No.';
            ToolTip = 'Specifies the tour this access slot is associated with.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = DimensionTour;
        }
        field(3; AccessStart; DateTime)
        {
            Caption = 'Access Start';
            ToolTip = 'Specifies the date and time when dimensional access begins for this slot.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(4; AccessEnd; DateTime)
        {
            Caption = 'Access End';
            ToolTip = 'Specifies the date and time when dimensional access expires for this slot.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(5; PortalCredentialCode; Code[20])
        {
            Caption = 'Portal Credential Code';
            ToolTip = 'Specifies the unique portal credential code issued for this access slot.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(6; Revoked; Boolean)
        {
            Caption = 'Revoked';
            ToolTip = 'Specifies whether this access slot has been revoked and is no longer valid.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(7; RevokedDateTime; DateTime)
        {
            Caption = 'Revoked Date/Time';
            ToolTip = 'Specifies the date and time when this access slot was revoked.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(8; RevokedReason; Text[250])
        {
            Caption = 'Revoked Reason';
            ToolTip = 'Specifies the reason this access slot was revoked.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(9; IssuedDateTime; DateTime)
        {
            Caption = 'Issued Date/Time';
            ToolTip = 'Specifies the date and time this access slot was issued.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(10; DimensionZoneCode; Code[20])
        {
            Caption = 'Dimension Zone Code';
            ToolTip = 'Specifies the dimensional zone this slot provides access to.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
        key(Tour; TourNo, Revoked)
        {
        }
        key(AccessWindow; AccessStart, AccessEnd)
        {
        }
    }
}
