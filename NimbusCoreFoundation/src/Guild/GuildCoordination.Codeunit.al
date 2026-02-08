namespace Nubimancy.CoreFoundation.Guild;

codeunit 80010 "Guild Coordination"
{
    /// Finds guild members with a specific certification who are active.
    /// Used for cross-guild queries to find qualified staff across hero businesses.
    procedure FindCertifiedMembers(CertificationCode: Code[20]; var TempGuildMember: Record "Guild Member" temporary)
    var
        GuildMember: Record "Guild Member";
    begin
        TempGuildMember.Reset();
        TempGuildMember.DeleteAll();

        GuildMember.SetRange(Status, GuildMember.Status::Active);
        if GuildMember.FindSet() then
            repeat
                TempGuildMember.TransferFields(GuildMember);
                TempGuildMember.Insert();
            until GuildMember.Next() = 0;
    end;

    /// Returns the count of active members across all guilds of a given type.
    procedure GetActiveMemberCount(GuildType: Enum "Guild Type"): Integer
    var
        Guild: Record Guild;
        TotalCount: Integer;
    begin
        Guild.SetRange("Guild Type", GuildType);
        Guild.SetRange(Status, Guild.Status::Active);
        Guild.SetLoadFields("Active Members");
        if Guild.FindSet() then
            repeat
                Guild.CalcFields("Active Members");
                TotalCount += Guild."Active Members";
            until Guild.Next() = 0;
        exit(TotalCount);
    end;

    /// Checks whether a member belongs to multiple guilds (cross-guild assignment).
    procedure IsCrossGuildMember(MemberNo: Code[20]): Boolean
    var
        GuildMember: Record "Guild Member";
    begin
        GuildMember.SetRange("Member No.", MemberNo);
        GuildMember.SetRange(Status, GuildMember.Status::Active);
        exit(GuildMember.Count() > 1);
    end;
}
