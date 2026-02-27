import SwiftUI

struct SpeechButton: View {
    let text: String
    @StateObject private var speechManager = SpeechManager.shared
    
    var body: some View {
        Button(action: {
            speechManager.toggleSpeak(text)
        }) {
            ZStack {
                Circle()
                    .fill(isThisSpeaking ? AppTheme.primaryPurple.opacity(0.1) : Color.clear)
                    .frame(width: 32, height: 32)
                
                Image(systemName: isThisSpeaking ? "speaker.wave.2.fill" : "speaker.wave.2")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(isThisSpeaking ? AppTheme.primaryPurple : AppTheme.textSecondary)
                    .scaleEffect(isThisSpeaking ? 1.1 : 1.0)
                    .animation(.easeInOut(duration: 0.2).repeatForever(autoreverses: true), value: isThisSpeaking)
            }
        }
        .buttonStyle(.plain)
    }
    
    private var isThisSpeaking: Bool {
        speechManager.isSpeaking && speechManager.currentlySpeakingText == text
    }
}
