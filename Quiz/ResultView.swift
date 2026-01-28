import SwiftUI

struct ResultView: View {
    @Binding var currentScreen: Screen
    @Binding var score: Int
    
    let totalQuestions: Int
    
    var body: some View {
        ZStack {
            VStack {
                Text("Driving Quiz")
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundStyle(Color(.white))
                    .padding(.top, 20)
                
                Spacer()
                
                VStack{
                    Text("結果")
                        .font(.system(size: 36, weight: .semibold))
                        .foregroundStyle(Color(.white))
                    Text("\(score)/\(totalQuestions)問正解")
                        .font(.system(size: 28, weight: .medium))
                        .foregroundStyle(Color(.white))
                    
                }
                
                Spacer()
                
                Button{
                    score = 0 //スコアをリセット
                    currentScreen = .start
                } label:{
                    Text("タイトルへ戻る")
                        .font(.system(size: 18,weight: .bold))
                        .padding(.vertical, 20)
                        .padding(.horizontal, 70)
                        .background(Color(.white))
                        .foregroundStyle(Color(.background))
                        .clipShape(.rect(cornerRadius: 10))
                        
                }
            }
            .padding()
        }
    }
}

#Preview {
    @Previewable @State var currentScreen: Screen = .result
    @Previewable @State var score: Int = 4
    ZStack {
        Color(.background)
            .ignoresSafeArea()
        ResultView(
            currentScreen: $currentScreen,
            score: $score,
            totalQuestions: 5
        )
    }
}
