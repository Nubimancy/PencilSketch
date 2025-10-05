namespace Nimbus.CoreFoundation.Guilds.Coordination;

/// <summary>
/// List page for Staff Assignments
/// </summary>
page 80013 StaffAssignmentList
{
    Caption = 'Staff Assignments';
    PageType = List;
    SourceTable = StaffAssignment;
    UsageCategory = Lists;
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(AssignmentNo; Rec.AssignmentNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the assignment number.';
                }
                field(GuildCode; Rec.GuildCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the guild code.';
                }
                field(MemberNo; Rec.MemberNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the member number.';
                }
                field(BusinessName; Rec.BusinessName)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the business name.';
                }
                field(BusinessOwner; Rec.BusinessOwner)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the business owner.';
                }
                field(AssignmentType; Rec.AssignmentType)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the assignment type.';
                }
                field(RoleDescription; Rec.RoleDescription)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the role description.';
                }
                field(StartDate; Rec.StartDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the start date.';
                }
                field(EndDate; Rec.EndDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the end date.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the assignment status.';
                }
            }
        }
    }
}
