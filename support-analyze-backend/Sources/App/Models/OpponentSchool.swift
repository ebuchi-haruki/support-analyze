import Fluent
import Vapor

final class OpponentSchool: Model, Content {
    static let schema = "opponent_schools"
    
    @ID(key: .id)
    var id: UUID?

    @Field(key: "my_team_id") // 登録した自チームのID
    var myTeamId: UUID

    @Field(key: "school_name") // 学校名
    var schoolName: String

    init() { }

    init(id: UUID? = nil, myTeamId: UUID, schoolName: String) {
        self.id = id
        self.myTeamId = myTeamId
        self.schoolName = schoolName
    }
}