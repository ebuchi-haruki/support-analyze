import Fluent
import Vapor

final class OpponentPitcher: Model, Content {
    static let schema = "opponent_pitchers"
    
    @ID(key: .id)
    var id: UUID?

    @Field(key: "opponent_school_id") // 所属校のID
    var opponentSchoolId: UUID

    @Field(key: "name")
    var name: String

    @Field(key: "pitch_types") // 球種(Int型などのリスト)
    var pitchTypes: [Int]

    @Field(key: "number") // 背番号
    var number: Int

    @Field(key: "throwing_hand") // 0:右, 1:左
    var throwingHand: Int

    @Field(key: "average_speed")
    var averageSpeed: Double

    @Field(key: "memo")
    var memo: String?

    init() { }

    init(id: UUID? = nil, opponentSchoolId: UUID, name: String, pitchTypes: [Int], number: Int, throwingHand: Int, averageSpeed: Double, memo: String? = nil) {
        self.id = id
        self.opponentSchoolId = opponentSchoolId
        self.name = name
        self.pitchTypes = pitchTypes
        self.number = number
        self.throwingHand = throwingHand
        self.averageSpeed = averageSpeed
        self.memo = memo
    }
}