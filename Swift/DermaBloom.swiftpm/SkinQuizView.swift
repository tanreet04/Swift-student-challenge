import SwiftUI

struct SkinQuizView: View {
    @Binding var userProfile: UserProfile
    @State private var currentSkinQuestion = 0
    @State private var currentHairQuestion = 0
    @State private var skinAnswers: [Int] = []
    @State private var hairAnswers: [Int] = []
    @State private var isHairPhase = false
    @State private var showResults = false
    @State private var animateQuestion = true
    
    private let skinQuestions = SampleData.skinQuizQuestions
    private let hairQuestions = SampleData.hairQuizQuestions
    
    private var progress: Double {
        let total = skinQuestions.count + hairQuestions.count
        let current = skinAnswers.count + hairAnswers.count
        return Double(current) / Double(total)
    }
    
    var body: some View {
        VStack(spacing: 0) {
            // Progress bar
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule()
                        .fill(AppTheme.primaryPurple.opacity(0.12))
                        .frame(height: 6)
                    Capsule()
                        .fill(AppTheme.mainGradient)
                        .frame(width: geo.size.width * progress, height: 6)
                }
            }
            .frame(height: 6)
            .padding(.horizontal, 20)
            .padding(.top, 16)
            
            Text(isHairPhase ? "💇 Hair Analysis" : "🧴 Skin Analysis")
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(AppTheme.primaryPurple)
                .padding(.top, 20)
            
            Spacer()
            
            // Question Area
            questionArea
                .opacity(animateQuestion ? 1 : 0)
                .offset(y: animateQuestion ? 0 : 20)
            
            Spacer()
        }
        .background(AppTheme.backgroundLight)
        .navigationTitle("Retake Quiz")
        .navigationBarTitleDisplayMode(.inline)
        .navigationDestination(isPresented: $showResults) {
            ResultsView(userProfile: $userProfile)
        }
    }
    
    @ViewBuilder
    private var questionArea: some View {
        let questions = isHairPhase ? hairQuestions : skinQuestions
        let currentIndex = isHairPhase ? currentHairQuestion : currentSkinQuestion
        
        if currentIndex < questions.count {
            let question = questions[currentIndex]
            
            VStack(spacing: 28) {
                HStack(alignment: .top, spacing: 12) {
                    Text(question.question)
                        .font(.system(size: 22, weight: .bold, design: .rounded))
                        .foregroundColor(AppTheme.textPrimary)
                        .multilineTextAlignment(.center)
                    
                    SpeechButton(text: question.question)
                        .padding(.top, 4)
                }
                .padding(.horizontal, 24)
                
                VStack(spacing: 14) {
                    ForEach(Array(question.options.enumerated()), id: \.offset) { idx, option in
                        Button(action: { selectAnswer(idx) }) {
                            HStack {
                                Text(option)
                                    .font(.system(size: 16, weight: .medium))
                                    .foregroundColor(AppTheme.textPrimary)
                                Spacer()
                                Image(systemName: "chevron.right")
                                    .foregroundColor(AppTheme.textSecondary)
                            }
                            .padding(18)
                            .background(Color.white)
                            .cornerRadius(14)
                            .shadow(color: AppTheme.primaryPurple.opacity(0.06), radius: 6, x: 0, y: 3)
                        }
                    }
                }
                .padding(.horizontal, 20)
            }
        }
    }
    
    private func selectAnswer(_ index: Int) {
        withAnimation(.easeIn(duration: 0.15)) {
            animateQuestion = false
        }
        
        Task {
            try? await Task.sleep(for: .milliseconds(200))
            if !isHairPhase {
                skinAnswers.append(index)
                if currentSkinQuestion < skinQuestions.count - 1 {
                    currentSkinQuestion += 1
                } else {
                    isHairPhase = true
                }
            } else {
                hairAnswers.append(index)
                if currentHairQuestion < hairQuestions.count - 1 {
                    currentHairQuestion += 1
                } else {
                    determineSkinType()
                    determineHairType()
                    showResults = true
                }
            }
            withAnimation(.easeOut(duration: 0.3)) {
                animateQuestion = true
            }
        }
    }
    
    private func determineSkinType() {
        guard let first = skinAnswers.first else { return }
        switch first {
        case 0: userProfile.skinType = .dry
        case 1: userProfile.skinType = .oily
        case 2: userProfile.skinType = .combination
        default: userProfile.skinType = .normal
        }
    }
    
    private func determineHairType() {
        guard let first = hairAnswers.first else { return }
        switch first {
        case 0: userProfile.hairType = .dry
        case 1: userProfile.hairType = .oily
        default: userProfile.hairType = .straight
        }
    }
}
