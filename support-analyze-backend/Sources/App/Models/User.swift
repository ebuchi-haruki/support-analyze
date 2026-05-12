import Fluent
import Vapor

final class User: Model, Content {
    static let schema = "users"
    
    @ID(key: .id)
    var id: UUID?

    @Field(key: "username") // ニックネーム
    var username: String

    @Field(key: "email")
    var email: String

    @Field(key: "password_hash")
    var passwordHash: String
    
    @Field(key: "team_id") // 所属チームのID
    var teamId: UUID?

    init() { }

    init(id: UUID? = nil, username: String, email: String, passwordHash: String, teamId: UUID? = nil) {
        self.id = id
        self.username = username
        self.email = email
        self.passwordHash = passwordHash
        self.teamId = teamId
    }
}