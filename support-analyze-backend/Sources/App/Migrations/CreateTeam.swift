import Fluent

struct CreateTeam: AsyncMigration {
    func prepare(on database: Database) async throws {
        try await database.schema("teams")
            .id()
            .field("team_name", .string, .required)
            .field("team_code", .string, .required)
            .field("team_password", .string, .required)
            .field("owner_user_id", .uuid, .required)
            .unique(on: "team_code") // チームコードの重複を防ぐ
            .create()
    }

    func revert(on database: Database) async throws {
        try await database.schema("teams").delete()
    }
}