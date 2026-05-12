import Fluent

struct CreatePitchLog: AsyncMigration {
    func prepare(on database: Database) async throws {
        try await database.schema("pitch_logs")
            .id()
            .field("game_id", .uuid, .required)
            .field("pitcher_id", .uuid, .required)
            .field("batter_id", .uuid, .required)
            .field("inning", .int, .required)
            .field("is_bottom", .int, .required)
            .field("ball_count", .int, .required)
            .field("strike_count", .int, .required)
            .field("out_count", .int, .required)
            .field("runner_status", .int, .required)
            .field("pitch_type", .int, .required)
            .field("course", .int, .required)
            .field("speed", .double, .required)
            .field("result", .string, .required)
            .field("hit_direction", .string, .required)
            .create()
    }

    func revert(on database: Database) async throws {
        try await database.schema("pitch_logs").delete()
    }
}