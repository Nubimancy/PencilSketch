namespace Nubimancy.CoreFoundation.Guild;

codeunit 80010 GuildCoordination
{
    /// Finds guild members with a specific certification who are active.
    /// Used for cross-guild queries to find qualified staff across hero businesses.
    procedure FindCertifiedMembers(CertificationCode: Code[20]; var TempGuildMember: Record "Guild Member" temporary)
    var
        GuildMember: Record "Guild Member";
        GuildMemberCert: Record GuildMemberCertification;
        IntEvents: Codeunit IntegrationEvents;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeFindCertifiedMembers(CertificationCode, TempGuildMember, IsHandled);
        if IsHandled then
            exit;

        TempGuildMember.Reset();
        TempGuildMember.DeleteAll();

        GuildMemberCert.SetRange(CertificationCode, CertificationCode);
        GuildMemberCert.SetRange(Status, CertificationStatus::Active);
        if GuildMemberCert.FindSet() then
            repeat
                if GuildMember.Get(GuildMemberCert.GuildCode, GuildMemberCert.MemberNo) then
                    if GuildMember.Status = GuildMemberStatus::Active then begin
                        TempGuildMember.TransferFields(GuildMember);
                        if TempGuildMember.Insert() then;
                    end;
            until GuildMemberCert.Next() = 0;

        IntEvents.OnAfterFindCertifiedMembers(CertificationCode, TempGuildMember);
    end;

    /// Returns the count of active members across all guilds of a given type.
    procedure GetActiveMemberCount(GuildType: Enum "Guild Type"): Integer
    var
        Guild: Record Guild;
        IntEvents: Codeunit IntegrationEvents;
        TotalCount: Integer;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeGetActiveMemberCount(GuildType, TotalCount, IsHandled);
        if IsHandled then
            exit(TotalCount);

        Guild.SetRange("Guild Type", GuildType);
        Guild.SetRange(Status, Guild.Status::Active);
        Guild.SetLoadFields("Active Members");
        if Guild.FindSet() then
            repeat
                Guild.CalcFields("Active Members");
                TotalCount += Guild."Active Members";
            until Guild.Next() = 0;

        IntEvents.OnAfterGetActiveMemberCount(GuildType, TotalCount);
        exit(TotalCount);
    end;

    /// Checks whether a member belongs to multiple guilds (cross-guild assignment).
    procedure IsCrossGuildMember(MemberNo: Code[20]): Boolean
    var
        GuildMember: Record "Guild Member";
        IntEvents: Codeunit IntegrationEvents;
        IsCrossGuild: Boolean;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeIsCrossGuildMember(MemberNo, IsCrossGuild, IsHandled);
        if IsHandled then
            exit(IsCrossGuild);

        GuildMember.SetRange("Member No.", MemberNo);
        GuildMember.SetRange(Status, GuildMemberStatus::Active);
        IsCrossGuild := GuildMember.Count() > 1;

        IntEvents.OnAfterIsCrossGuildMember(MemberNo, IsCrossGuild);
        exit(IsCrossGuild);
    end;
}
