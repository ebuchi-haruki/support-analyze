import NIOSSL
import Fluent
import FluentPostgresDriver
import Vapor

public func configure(_ app: Application) throws {
    // データベース接続設定（ここはそのまま）
    app.databases.use(DatabaseConfigurationFactory.postgres(configuration: .init(
        hostname: "localhost",
        username: "vapor_username",
        password: "vapor_password",
        database: "vapor_database",
        tls: .prefer(.init(caCertificates: .none))
    )), as: .psql)

    // マイグレーションの登録
    // app.migrations.add(CreateTodo())  <-- この行を削除またはコメントアウト
    
    try routes(app)
}