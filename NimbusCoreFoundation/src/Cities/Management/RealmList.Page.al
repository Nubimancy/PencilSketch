namespace Nimbus.CoreFoundation.Cities.Management;

/// <summary>
/// List page for Realms
/// </summary>
page 80001 RealmList
{
    Caption = 'Realms';
    PageType = List;
    SourceTable = Realm;
    CardPageId = RealmCard;
    UsageCategory = Lists;
    ApplicationArea = All;
    Editable = false;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the realm code.';
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the realm name.';
                }
                field(MagicalIntensity; Rec.MagicalIntensity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the magical intensity level (0-10).';
                }
                field(StabilityRating; Rec.StabilityRating)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the dimensional stability rating (0-10).';
                }
                field(AccessRestricted; Rec.AccessRestricted)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether access to this realm is restricted.';
                }
                field(GovernanceType; Rec.GovernanceType)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of governance in this realm.';
                }
                field(Blocked; Rec.Blocked)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this realm is blocked.';
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(Cities)
            {
                Caption = 'Cities';
                Image = ViewDetails;
                RunObject = page CityList;
                RunPageLink = RealmCode = field(Code);
                ToolTip = 'View cities in this realm.';
                ApplicationArea = All;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(Cities_Promoted; Cities)
                {
                }
            }
        }
    }
}
