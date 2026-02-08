namespace Nubimancy.PortalShop.Inventory;

using Microsoft.Inventory.Item;

page 61003 "Cross-Shop Inventory Browser"
{
    Caption = 'Cross-Shop Inventory Browser';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Item;
    Editable = false;
    AboutTitle = 'Browse inventory across shops';
    AboutText = 'Search and view item availability across all portal-connected shop locations. Create cross-location reservations and coordinate inventory transfers through the portal gateway network.';

    layout
    {
        area(Content)
        {
            repeater(Items)
            {
                field("No."; Rec."No.")
                {
                    Caption = 'No.';
                    ToolTip = 'Specifies the item number.';
                    ApplicationArea = All;
                }
                field("Description"; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies the item description.';
                    ApplicationArea = All;
                }
                field("Base Unit of Measure"; Rec."Base Unit of Measure")
                {
                    Caption = 'Base Unit of Measure';
                    ToolTip = 'Specifies the base unit of measure for the item.';
                    ApplicationArea = All;
                }
                field(Inventory; Rec.Inventory)
                {
                    Caption = 'Total Inventory';
                    ToolTip = 'Specifies the total inventory across all locations.';
                    ApplicationArea = All;
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    Caption = 'Unit Price';
                    ToolTip = 'Specifies the unit price of the item.';
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(SearchAcrossLocations)
            {
                Caption = 'Search Across Locations';
                ToolTip = 'Searches for availability of the selected item across all shop locations.';
                ApplicationArea = All;
                Image = Find;

                trigger OnAction()
                var
                    InvSearch: Codeunit "Cross-Location Inv. Search";
                    AvailableQty: Decimal;
                begin
                    AvailableQty := InvSearch.GetTotalAvailableAcrossLocations(Rec."No.");
                    Message(TotalAvailableLbl, Rec."No.", Rec.Description, AvailableQty);
                end;
            }
            action(CreateReservation)
            {
                Caption = 'Create Cross-Location Reservation';
                ToolTip = 'Creates a reservation for this item at another location.';
                ApplicationArea = All;
                Image = Reserve;

                trigger OnAction()
                var
                    CrossLocReservation: Record "Cross-Location Reservation";
                begin
                    CrossLocReservation.Init();
                    CrossLocReservation."Item No." := Rec."No.";
                    CrossLocReservation."Reservation Date" := Today();
                    Page.RunModal(0, CrossLocReservation);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                actionref(SearchAcrossLocations_Promoted; SearchAcrossLocations)
                {
                }
                actionref(CreateReservation_Promoted; CreateReservation)
                {
                }
            }
        }
    }

    var
        TotalAvailableLbl: Label 'Item %1 - %2: Total available across all locations: %3', Comment = '%1 = Item No., %2 = Description, %3 = Quantity';
}
