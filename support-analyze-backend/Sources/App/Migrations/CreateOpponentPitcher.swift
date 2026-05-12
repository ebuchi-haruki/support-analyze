import Fluent

struct CreateOpponentPitcher: AsyncMigration {
    func prepare(on database: Database) async throws {
        try await database.schema("opponent_pitchers")
            .id()
            .field("opponent_school_id", .uuid, .required)
            .field("name", .string, .required)
            .field("pitch_types", .array(of: .int), .required)
            .field("number", .int, .required)
            .field("throwing_hand", .int, .required)
            .field("average_speed", .double, .required)
            .field("memo", .string)
            .create()
    }

    func revert(on database: Database) async throws {
        try await database.schema("opponent_pitchers").delete()
    }
}