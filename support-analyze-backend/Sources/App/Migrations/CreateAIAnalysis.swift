import Fluent

struct CreateAIAnalysis: AsyncMigration {
    func prepare(on database: Database) async throws {
        try await database.schema("ai_analyses")
            .id()
            .field("target_id", .uuid, .required)
            .field("advice_text", .string, .required)
            .field("analysis_period", .string, .required)
            .field("graph_data_json", .string, .required)
            .field("created_at", .datetime)
            .create()
    }

    func revert(on database: Database) async throws {
        try await database.schema("ai_analyses").delete()
    }
}