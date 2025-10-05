namespace Nimbus.CoreFoundation.Cities.Management;

/// <summary>
/// Card page for Realm
/// </summary>
page 80002 RealmCard
{
    Caption = 'Realm Card';
    PageType = Card;
    SourceTable = Realm;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';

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
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies a description of the realm.';
                    MultiLine = true;
                }
            }
            group(Characteristics)
            {
                Caption = 'Characteristics';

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
                field(GovernanceType; Rec.GovernanceType)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of governance in this realm.';
                }
            }
            group(Access)
            {
                Caption = 'Access';

                field(AccessRestricted; Rec.AccessRestricted)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether access to this realm is restricted.';
                }
                field(Blocked; Rec.Blocked)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this realm is blocked.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Links; Links)
            {
                ApplicationArea = All;
            }
            systempart(Notes; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(navigation)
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
