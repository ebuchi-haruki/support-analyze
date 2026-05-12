import Fluent
import Vapor

final class Game: Model, Content {
    static let schema = "games"
    
    @ID(key: .id)
    var id: UUID?

    @Field(key: "opponent_school_id") // どの学校との試合か
    var opponentSchoolId: UUID

    @Field(key: "date") // 日程
    var date: Date

    @Field(key: "stadium") // 球場
    var stadium: String

    @Field(key: "my_pitcher_name") // 自チームの先発投手名
    var myPitcherName: String

    init() { }

    init(id: UUID? = nil, opponentSchoolId: UUID, date: Date, stadium: String, myPitcherName: String) {
        self.id = id
        self.opponentSchoolId = opponentSchoolId
        self.date = date
        self.stadium = stadium
        self.myPitcherName = myPitcherName
    }
}