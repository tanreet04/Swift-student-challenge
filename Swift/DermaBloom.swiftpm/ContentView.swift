import SwiftUI

struct ContentView: View {
    @State private var showSplash = true
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding = false
    @AppStorage("hasCompletedQuiz") private var hasCompletedQuiz = false
    @State private var userProfile = SampleData.defaultUser
    
    var body: some View {
        ZStack {
            if showSplash {
                SplashView(showSplash: $showSplash)
                    .transition(.opacity)
            } else if !hasCompletedOnboarding {
                OnboardingView(hasCompletedOnboarding: $hasCompletedOnboarding)
                    .transition(.opacity)
            } else if !hasCompletedQuiz {
                // Quiz comes BEFORE the dashboard
                NavigationStack {
                    InitialQuizView(userProfile: $userProfile, hasCompletedQuiz: $hasCompletedQuiz)
                }
                .transition(.opacity)
            } else {
                MainTabView(userProfile: $userProfile)
                    .transition(.opacity)
            }
        }
        .animation(.easeInOut(duration: 0.5), value: showSplash)
        .animation(.easeInOut(duration: 0.5), value: hasCompletedOnboarding)
        .animation(.easeInOut(duration: 0.5), value: hasCompletedQuiz)
    }
}

// MARK: - Initial Quiz View (Before Dashboard)

struct InitialQuizView: View {
    @Binding var userProfile: UserProfile
    @Binding var hasCompletedQuiz: Bool
    
    @State private var currentSkinQuestion = 0
    @State private var currentHairQuestion = 0
    @State private var skinAnswers: [Int] = []
    @State private var hairAnswers: [Int] = []
    @State private var quizPhase: QuizPhase = .welcome
    @State private var animateQuestion = true
    @State private var showAnalyzing = false
    @State private var analyzeProgress: CGFloat = 0
    
    enum QuizPhase {
        case welcome, skin, hair, analyzing, results
    }
    
    private let skinQuestions = SampleData.skinQuizQuestions
    private let hairQuestions = SampleData.hairQuizQuestions
    
    private var progress: Double {
        switch quizPhase {
        case .welcome: return 0
        case .skin:
            return Double(skinAnswers.count) / Double(skinQuestions.count + hairQuestions.count)
        case .hair:
            return Double(skinAnswers.count + hairAnswers.count) / Double(skinQuestions.count + hairQuestions.count)
        case .analyzing, .results: return 1.0
        }
    }
    
    var body: some View {
        VStack(spacing: 0) {
            if quizPhase != .welcome && quizPhase != .analyzing && quizPhase != .results {
                // Progress bar
                GeometryReader { geo in
                    ZStack(alignment: .leading) {
                        Capsule()
                            .fill(AppTheme.primaryPurple.opacity(0.12))
                            .frame(height: 6)
                        Capsule()
                            .fill(AppTheme.mainGradient)
                            .frame(width: geo.size.width * progress, height: 6)
                            .animation(.easeInOut(duration: 0.4), value: progress)
                    }
                }
                .frame(height: 6)
                .padding(.horizontal, 20)
                .padding(.top, 16)
                
                // Phase Label
                Text(quizPhase == .skin ? "🧴 Skin Analysis" : "💇 Hair Analysis")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(AppTheme.primaryPurple)
                    .padding(.top, 20)
            }
            
            Spacer()
            
            switch quizPhase {
            case .welcome:
                welcomeView
            case .skin, .hair:
                questionView
                    .opacity(animateQuestion ? 1 : 0)
                    .offset(y: animateQuestion ? 0 : 20)
            case .analyzing:
                analyzingView
            case .results:
                resultsPreviewView
            }
            
            Spacer()
        }
        .background(AppTheme.backgroundLight)
        .navigationBarTitleDisplayMode(.inline)
    }
    
    // MARK: - Welcome
    private var welcomeView: some View {
        VStack(spacing: 28) {
            ZStack {
                Circle()
                    .fill(AppTheme.primaryPurple.opacity(0.1))
                    .frame(width: 140, height: 140)
                
                Image(systemName: "face.smiling")
                    .font(.system(size: 64))
                    .foregroundStyle(AppTheme.mainGradient)
            }
            
            VStack(spacing: 12) {
                Text("Let's Analyze Your Skin & Hair")
                    .font(.system(size: 26, weight: .bold, design: .rounded))
                    .foregroundColor(AppTheme.textPrimary)
                    .multilineTextAlignment(.center)
                
                Text("Answer a few quick questions so we can create your personalized skincare routine.")
                    .font(.system(size: 16))
                    .foregroundColor(AppTheme.textSecondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 32)
            }
            
            Button(action: {
                withAnimation { quizPhase = .skin }
            }) {
                HStack(spacing: 8) {
                    Text("Start Quiz")
                    Image(systemName: "arrow.right")
                }
            }
            .buttonStyle(PrimaryButtonStyle(color: AppTheme.primaryPurple))
            .padding(.horizontal, 40)
        }
    }
    
    // MARK: - Question View
    @ViewBuilder
    private var questionView: some View {
        let questions = quizPhase == .skin ? skinQuestions : hairQuestions
        let currentIndex = quizPhase == .skin ? currentSkinQuestion : currentHairQuestion
        
        if currentIndex < questions.count {
            let question = questions[currentIndex]
            
            VStack(spacing: 28) {
                Text(question.question)
                    .font(.system(size: 22, weight: .bold, design: .rounded))
                    .foregroundColor(AppTheme.textPrimary)
                    .multilineTextAlignment(.center)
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
                                    .font(.system(size: 14))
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
    
    // MARK: - Analyzing View
    private var analyzingView: some View {
        VStack(spacing: 28) {
            ZStack {
                Circle()
                    .fill(AppTheme.primaryPurple.opacity(0.1))
                    .frame(width: 120, height: 120)
                
                Image(systemName: "person.badge.shield.checkmark.fill")
                    .font(.system(size: 50))
                    .foregroundStyle(AppTheme.mainGradient)
            }
            
            VStack(spacing: 12) {
                Text("Analyzing your skin...")
                    .font(.system(size: 22, weight: .bold, design: .rounded))
                    .foregroundColor(AppTheme.textPrimary)
                
                Text("Creating your personalized routine")
                    .font(.system(size: 15))
                    .foregroundColor(AppTheme.textSecondary)
            }
            
            // Progress
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule()
                        .fill(AppTheme.primaryPurple.opacity(0.15))
                        .frame(height: 8)
                    Capsule()
                        .fill(AppTheme.mainGradient)
                        .frame(width: geo.size.width * analyzeProgress, height: 8)
                }
            }
            .frame(height: 8)
            .padding(.horizontal, 50)
        }
        .onAppear {
            Task {
                for i in 1...20 {
                    try? await Task.sleep(for: .milliseconds(100))
                    analyzeProgress = CGFloat(i) / 20.0
                }
                
                determineSkinType()
                determineHairType()
                
                withAnimation { quizPhase = .results }
            }
        }
    }
    
    // MARK: - Results Preview
    private var resultsPreviewView: some View {
        VStack(spacing: 28) {
            ZStack {
                Circle()
                    .fill(AppTheme.accentTeal.opacity(0.15))
                    .frame(width: 100, height: 100)
                Image(systemName: "checkmark.circle.fill")
                    .font(.system(size: 50))
                    .foregroundColor(AppTheme.accentTeal)
            }
            
            VStack(spacing: 16) {
                Text("Your Results")
                    .font(.system(size: 26, weight: .bold, design: .rounded))
                    .foregroundColor(AppTheme.textPrimary)
                
                // Results Cards
                HStack(spacing: 14) {
                    ResultChip(label: "Skin Type", value: userProfile.skinType.rawValue, icon: userProfile.skinType.icon, color: userProfile.skinType.color)
                    ResultChip(label: "Hair Type", value: userProfile.hairType.rawValue, icon: "comb.fill", color: AppTheme.accentCoral)
                }
                .padding(.horizontal, 20)
                
                Text("Your personalized routine is ready! 🎉")
                    .font(.system(size: 15))
                    .foregroundColor(AppTheme.textSecondary)
            }
            
            Button(action: {
                withAnimation {
                    hasCompletedQuiz = true
                }
            }) {
                HStack(spacing: 8) {
                    Text("Go to Dashboard")
                    Image(systemName: "arrow.right")
                }
            }
            .buttonStyle(PrimaryButtonStyle(color: AppTheme.primaryPurple))
            .padding(.horizontal, 40)
        }
    }
    
    // MARK: - Actions
    private func selectAnswer(_ index: Int) {
        withAnimation(.easeIn(duration: 0.15)) {
            animateQuestion = false
        }
        
        Task {
            try? await Task.sleep(for: .milliseconds(200))
            if quizPhase == .skin {
                skinAnswers.append(index)
                if currentSkinQuestion < skinQuestions.count - 1 {
                    currentSkinQuestion += 1
                } else {
                    quizPhase = .hair
                }
            } else {
                hairAnswers.append(index)
                if currentHairQuestion < hairQuestions.count - 1 {
                    currentHairQuestion += 1
                } else {
                    withAnimation { quizPhase = .analyzing }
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

// MARK: - Result Chip

struct ResultChip: View {
    let label: String
    let value: String
    let icon: String
    let color: Color
    
    var body: some View {
        VStack(spacing: 10) {
            ZStack {
                Circle()
                    .fill(color.opacity(0.15))
                    .frame(width: 48, height: 48)
                Image(systemName: icon)
                    .font(.system(size: 22))
                    .foregroundColor(color)
            }
            
            Text(label)
                .font(.system(size: 12))
                .foregroundColor(AppTheme.textSecondary)
            
            Text(value)
                .font(.system(size: 18, weight: .bold, design: .rounded))
                .foregroundColor(color)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 18)
        .cardStyle()
    }
}
