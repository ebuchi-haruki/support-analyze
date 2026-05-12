import Fluent
import Vapor

final class PitchLog: Model, Content {
    static let schema = "pitch_logs"
    
    @ID(key: .id)
    var id: UUID?

    @Field(key: "game_id")
    var gameId: UUID

    @Field(key: "pitcher_id")
    var pitcherId: UUID

    @Field(key: "batter_id")
    var batterId: UUID

    @Field(key: "inning") // 1〜12
    var inning: Int

    @Field(key: "is_bottom") // 0:表, 1:裏
    var isBottom: Int

    @Field(key: "ball_count") // B
    var ballCount: Int

    @Field(key: "strike_count") // S
    var strikeCount: Int

    @Field(key: "out_count") // O
    var outCount: Int

    @Field(key: "runner_status") // 0:なし, 1:1塁...
    var runnerStatus: Int

    @Field(key: "pitch_type") // 球種(int)
    var pitchType: Int

    @Field(key: "course") // 1〜16のゾーン
    var course: Int

    @Field(key: "speed") // 投球速度
    var speed: Double

    @Field(key: "result") // 打者の結果
    var result: String

    @Field(key: "hit_direction") // 打球方向
    var hitDirection: String

    init() { }

    init(id: UUID? = nil, gameId: UUID, pitcherId: UUID, batterId: UUID, inning: Int, isBottom: Int, ballCount: Int, strikeCount: Int, outCount: Int, runnerStatus: Int, pitchType: Int, course: Int, speed: Double, result: String, hitDirection: String) {
        self.id = id
        self.gameId = gameId
        self.pitcherId = pitcherId
        self.batterId = batterId
        self.inning = inning
        self.isBottom = isBottom
        self.ballCount = ballCount
        self.strikeCount = strikeCount
        self.outCount = outCount
        self.runnerStatus = runnerStatus
        self.pitchType = pitchType
        self.course = course
        self.speed = speed
        self.result = result
        self.hitDirection = hitDirection
    }
}