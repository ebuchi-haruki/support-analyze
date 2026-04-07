import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            Image(systemName: "baseball")
                .resizable()
                .scaledToFit()
                .frame(width: 400, height: 400)
                .foregroundStyle(.gray)
                .offset(x: 130, y: -230)
            ZStack {
                Rectangle()
                    .foregroundStyle(.black)
                    .frame(width: 250, height: 80)
                Text("LOGIN")
                    .foregroundStyle(Color.white)
                    .font(.largeTitle)
            }
            Text("ログイン")
                .font(Font.largeTitle.bold())
            Image(systemName: "baseball")
                .resizable()
                .scaledToFit()
                .frame(width: 400, height: 400)
                .foregroundStyle(.gray)
                .offset(x: -130, y: 170)
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
