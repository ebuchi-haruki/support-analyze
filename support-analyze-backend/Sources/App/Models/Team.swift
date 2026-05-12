import Fluent
import Vapor

final class Team: Model, Content {
    static let schema = "teams" // テーブル名
    
    @ID(key: .id)
    var id: UUID?

    @Field(key: "team_name")
    var teamName: String

    @Field(key: "team_code")
    var teamCode: String

    @Field(key: "team_password")
    var teamPassword: String

    @Field(key: "owner_user_id")
    var ownerUserId: UUID

    init() { }

    init(id: UUID? = nil, teamName: String, teamCode: String, teamPassword: String, ownerUserId: UUID) {
        self.id = id
        self.teamName = teamName
        self.teamCode = teamCode
        self.teamPassword = teamPassword
        self.ownerUserId = ownerUserId
    }
}