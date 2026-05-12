import NIOSSL
import Fluent
import FluentPostgresDriver
import Vapor

// configures your application
public func configure(_ app: Application) async throws {
    // uncomment to serve files from /Public folder
    // app.middleware.use(FileMiddleware(publicDirectory: app.directory.publicDirectory))

    app.databases.use(DatabaseConfigurationFactory.postgres(configuration: .init(
        hostname: Environment.get("DATABASE_HOST") ?? "localhost",
        port: Environment.get("DATABASE_PORT").flatMap(Int.init(_:)) ?? SQLPostgresConfiguration.ianaPortNumber,
        username: Environment.get("DATABASE_USERNAME") ?? "vapor_username",
        password: Environment.get("DATABASE_PASSWORD") ?? "vapor_password",
        database: Environment.get("DATABASE_NAME") ?? "vapor_database",
        tls: .prefer(try .init(configuration: .clientDefault)))
    ), as: .psql)

    // app.migrations.add(CreateTodo())

    // マイグレーションの登録
    // app.migrations.add(CreateTodo())  <-- この行を削除またはコメントアウト

    // app.migrations.add(...) が並んでいるところに追記
    app.migrations.add(CreateTeam())
    app.migrations.add(CreateUser())
    app.migrations.add(CreateOpponentSchool())
    app.migrations.add(CreateOpponentPitcher())
    app.migrations.add(CreateOpponentBatter())
    app.migrations.add(CreateGame())
    app.migrations.add(CreatePitchLog())
    app.migrations.add(CreateAIAnalysis())
    
    try routes(app)
}
