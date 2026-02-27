import SwiftUI

struct HomeView: View {
    @Binding var userProfile: UserProfile
    @State private var showAnalysis = false
    @State private var dailyTip: DailyTip = SampleData.randomTip()
    @State private var animateCards = false
    
    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 20) {
                    headerSection
                    environmentPicker
                    correlationInsightCard
                    skinHairInfo
                    environmentalRecomendationCard
                    actionButtons
                    dailyTipCard
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 30)
            }
            .background(AppTheme.backgroundLight)
            .navigationDestination(isPresented: $showAnalysis) {
                ResultsView(userProfile: $userProfile)
            }
        }
    }
    
    // MARK: - Header
    private var headerSection: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Welcome 👋")
                .font(.system(size: 28, weight: .bold, design: .rounded))
                .foregroundColor(AppTheme.textPrimary)
            
            HStack(spacing: 16) {
                HStack(spacing: 6) {
                    Text("Your Skin:")
                        .font(.system(size: 15))
                        .foregroundColor(AppTheme.textSecondary)
                    Text(userProfile.skinType.rawValue)
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundColor(AppTheme.accentTeal)
                }
                
                HStack(spacing: 6) {
                    Text("Your Hair:")
                        .font(.system(size: 15))
                        .foregroundColor(AppTheme.textSecondary)
                    Text(userProfile.hairType.rawValue)
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundColor(AppTheme.accentCoral)
                }
            }
        }
        .padding(.top, 16)
    }
    
    // MARK: - Info Chips
    private var skinHairInfo: some View {
        HStack(spacing: 12) {
            InfoChip(icon: userProfile.skinType.icon, label: "Skin", value: userProfile.skinType.rawValue, color: AppTheme.accentTeal)
            InfoChip(icon: "comb.fill", label: "Hair", value: userProfile.hairType.rawValue, color: AppTheme.accentCoral)
        }
        .opacity(animateCards ? 1 : 0)
        .offset(y: animateCards ? 0 : 20)
        .onAppear {
            withAnimation(.easeOut(duration: 0.5).delay(0.1)) {
                animateCards = true
            }
        }
    }
    

    
    // MARK: - Action Buttons
    private var actionButtons: some View {
        VStack(spacing: 14) {
            Button(action: { showAnalysis = true }) {
                HStack(spacing: 12) {
                    Image(systemName: "magnifyingglass")
                        .font(.system(size: 20, weight: .medium))
                    Text("View My Full Analysis")
                        .font(.system(size: 17, weight: .semibold))
                }
            }
            .buttonStyle(PrimaryButtonStyle(color: AppTheme.accentTeal))
        }
    }
    
    // MARK: - Daily Tip
    private var dailyTipCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Daily Tip 💡")
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(AppTheme.textSecondary)
            
            HStack(spacing: 14) {
                VStack(alignment: .leading, spacing: 4) {
                    HStack(spacing: 8) {
                        Text(dailyTip.title)
                            .font(.system(size: 17, weight: .bold, design: .rounded))
                            .foregroundColor(AppTheme.textPrimary)
                        
                        SpeechButton(text: "\(dailyTip.title). \(dailyTip.description)")
                    }
                    Text(dailyTip.description)
                        .font(.system(size: 14))
                        .foregroundColor(AppTheme.textSecondary)
                        .lineLimit(2)
                }
                
                Spacer()
                
                ZStack {
                    Circle()
                        .fill(AppTheme.primaryPurple.opacity(0.1))
                        .frame(width: 52, height: 52)
                    Image(systemName: dailyTip.icon)
                        .font(.system(size: 24))
                        .foregroundColor(AppTheme.primaryPurple)
                }
            }
            .padding(16)
            .cardStyle()
        }
    }
    
    // MARK: - Environment Picker
    private var environmentPicker: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Environment Mode 🌍")
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(AppTheme.textSecondary)
            
            HStack(spacing: 8) {
                ForEach(EnvironmentType.allCases) { env in
                    Button(action: {
                        withAnimation(.spring()) {
                            userProfile.currentEnvironment = env
                        }
                    }) {
                        VStack(spacing: 4) {
                            Image(systemName: env.icon)
                                .font(.system(size: 16))
                            Text(env.rawValue)
                                .font(.system(size: 11, weight: .bold))
                        }
                        .foregroundColor(userProfile.currentEnvironment == env ? .white : env.color)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 10)
                        .background(userProfile.currentEnvironment == env ? env.color : env.color.opacity(0.1))
                        .cornerRadius(12)
                    }
                }
            }
        }
    }
    
    // MARK: - Correlation Insight
    private var correlationInsightCard: some View {
        let insight = RuleEngine.getCorrelationInsight(from: userProfile.recentDiet, skinType: userProfile.skinType)
        
        return VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: "brain.head.profile")
                    .foregroundColor(AppTheme.primaryPurple)
                Text("Smart Correlation")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(AppTheme.textSecondary)
                Spacer()
                Text("LIVE")
                    .font(.system(size: 10, weight: .bold))
                    .foregroundColor(.white)
                    .padding(.horizontal, 6)
                    .padding(.vertical, 2)
                    .background(AppTheme.accentCoral)
                    .cornerRadius(4)
            }
            
            HStack(spacing: 14) {
                ZStack {
                    Circle()
                        .fill(AppTheme.primaryPurple.opacity(0.1))
                        .frame(width: 44, height: 44)
                    Image(systemName: insight.icon)
                        .font(.system(size: 20))
                        .foregroundColor(AppTheme.primaryPurple)
                }
                
                VStack(alignment: .leading, spacing: 2) {
                    HStack(spacing: 8) {
                        Text(insight.title)
                            .font(.system(size: 15, weight: .bold))
                            .foregroundColor(AppTheme.textPrimary)
                        
                        SpeechButton(text: "\(insight.title). \(insight.insight)")
                    }
                    Text(insight.insight)
                        .font(.system(size: 12))
                        .foregroundColor(AppTheme.textPrimary)
                        .lineLimit(2)
                }
            }
        }
        .padding(14)
        .cardStyle()
        .background(AppTheme.primaryPurple.opacity(0.04))
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(AppTheme.primaryPurple.opacity(0.25), lineWidth: 1)
        )
    }
    
    // MARK: - Environmental Recommendation
    private var environmentalRecomendationCard: some View {
        let recs = RuleEngine.getEnvironmentRecomendation(for: userProfile.currentEnvironment, skinType: userProfile.skinType)
        
        return VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: userProfile.currentEnvironment.icon)
                    .foregroundColor(userProfile.currentEnvironment.color)
                Text("\(userProfile.currentEnvironment.rawValue) Adaptation")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(AppTheme.textSecondary)
                
                Spacer()
                
                SpeechButton(text: "Recommendations for \(userProfile.currentEnvironment.rawValue) environment: \(recs.joined(separator: ". "))")
            }
            
            VStack(alignment: .leading, spacing: 8) {
                ForEach(recs, id: \.self) { rec in
                    HStack(alignment: .top, spacing: 8) {
                        Image(systemName: "smallcircle.filled.circle")
                            .font(.system(size: 8))
                            .foregroundColor(userProfile.currentEnvironment.color)
                            .padding(.top, 4)
                        Text(rec)
                            .font(.system(size: 13))
                            .foregroundColor(AppTheme.textPrimary)
                    }
                }
            }
        }
        .padding(16)
        .cardStyle()
    }
}

// MARK: - Info Chip (unchanged)

struct InfoChip: View {
    let icon: String
    let label: String
    let value: String
    let color: Color
    
    var body: some View {
        HStack(spacing: 10) {
            ZStack {
                Circle()
                    .fill(color.opacity(0.15))
                    .frame(width: 40, height: 40)
                Image(systemName: icon)
                    .font(.system(size: 18))
                    .foregroundColor(color)
            }
            
            VStack(alignment: .leading, spacing: 2) {
                Text(label)
                    .font(.system(size: 12))
                    .foregroundColor(AppTheme.textSecondary)
                Text(value)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundColor(AppTheme.textPrimary)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(14)
        .cardStyle()
    }
}
