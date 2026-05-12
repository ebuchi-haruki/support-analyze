import Fluent
import Vapor

final class OpponentBatter: Model, Content {
    static let schema = "opponent_batters"
    
    @ID(key: .id)
    var id: UUID?

    @Field(key: "opponent_school_id") // 所属校のID
    var opponentSchoolId: UUID

    @Field(key: "name")
    var name: String

    @Field(key: "number") // 背番号
    var number: Int

    @Field(key: "batting_side") // 0:右, 1:左, 2:両
    var battingSide: Int

    @Field(key: "batting_style") // 打球傾向 (例: 0:引っ張り, 1:広角, 2:流し)
    var battingStyle: Int

    @Field(key: "memo")
    var memo: String?

    init() { }

    init(id: UUID? = nil, opponentSchoolId: UUID, name: String, number: Int, battingSide: Int, battingStyle: Int, memo: String? = nil) {
        self.id = id
        self.opponentSchoolId = opponentSchoolId
        self.name = name
        self.number = number
        self.battingSide = battingSide
        self.battingStyle = battingStyle
        self.memo = memo
    }
}