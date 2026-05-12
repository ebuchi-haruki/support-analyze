import Fluent

struct CreateGame: AsyncMigration {
    func prepare(on database: Database) async throws {
        try await database.schema("games")
            .id()
            .field("opponent_school_id", .uuid, .required)
            .field("date", .datetime, .required)
            .field("stadium", .string, .required)
            .field("my_pitcher_name", .string, .required)
            .create()
    }

    func revert(on database: Database) async throws {
        try await database.schema("games").delete()
    }
}