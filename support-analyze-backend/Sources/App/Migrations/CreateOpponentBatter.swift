import Fluent

struct CreateOpponentBatter: AsyncMigration {
    func prepare(on database: Database) async throws {
        try await database.schema("opponent_batters")
            .id()
            .field("opponent_school_id", .uuid, .required)
            .field("name", .string, .required)
            .field("number", .int, .required)
            .field("batting_side", .int, .required)
            .field("batting_style", .int, .required)
            .field("memo", .string)
            .create()
    }

    func revert(on database: Database) async throws {
        try await database.schema("opponent_batters").delete()
    }
}