import Fluent

struct CreateOpponentSchool: AsyncMigration {
    func prepare(on database: Database) async throws {
        try await database.schema("opponent_schools")
            .id()
            .field("my_team_id", .uuid, .required)
            .field("school_name", .string, .required)
            .create()
    }

    func revert(on database: Database) async throws {
        try await database.schema("opponent_schools").delete()
    }
}