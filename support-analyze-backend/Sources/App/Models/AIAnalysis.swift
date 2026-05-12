import Fluent
import Vapor

final class AIAnalysis: Model, Content {
    static let schema = "ai_analyses"
    
    @ID(key: .id)
    var id: UUID?

    @Field(key: "target_id") // 試合ID または 対戦校ID
    var targetId: UUID

    @Field(key: "advice_text") // AIからのアドバイス（文章）
    var adviceText: String

    @Field(key: "analysis_period") // 分析対象期間（例: "2026/05〜2026/06"）
    var analysisPeriod: String

    @Field(key: "graph_data_json") // グラフ用データ（JSON形式の文字列）
    var graphDataJson: String

    @Timestamp(key: "created_at", on: .create) // 作成日時を自動記録
    var createdAt: Date?

    init() { }

    init(id: UUID? = nil, targetId: UUID, adviceText: String, analysisPeriod: String, graphDataJson: String) {
        self.id = id
        self.targetId = targetId
        self.adviceText = adviceText
        self.analysisPeriod = analysisPeriod
        self.graphDataJson = graphDataJson
    }
}