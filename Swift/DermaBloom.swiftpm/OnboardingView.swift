import SwiftUI

struct OnboardingView: View {
    @Binding var hasCompletedOnboarding: Bool
    @State private var currentPage = 0
    
    private let pages = SampleData.onboardingPages
    
    var body: some View {
        VStack(spacing: 0) {
            TabView(selection: $currentPage) {
                ForEach(Array(pages.enumerated()), id: \.element.id) { index, page in
                    OnboardingPageView(page: page)
                        .tag(index)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            .animation(.easeInOut, value: currentPage)
            
            // Page Indicator + Button
            VStack(spacing: 32) {
                // Custom dots
                HStack(spacing: 10) {
                    ForEach(0..<pages.count, id: \.self) { i in
                        Circle()
                            .fill(i == currentPage ? AppTheme.primaryPurple : AppTheme.primaryPurple.opacity(0.25))
                            .frame(width: i == currentPage ? 10 : 8, height: i == currentPage ? 10 : 8)
                            .animation(.easeInOut(duration: 0.2), value: currentPage)
                    }
                }
                
                // Get Started Button
                Button(action: {
                    if currentPage < pages.count - 1 {
                        withAnimation { currentPage += 1 }
                    } else {
                        withAnimation(.easeInOut) {
                            hasCompletedOnboarding = true
                        }
                    }
                }) {
                    HStack {
                        Text(currentPage == pages.count - 1 ? "Get Started" : "Next")
                        if currentPage == pages.count - 1 {
                            Image(systemName: "arrow.right")
                        }
                    }
                }
                .buttonStyle(PrimaryButtonStyle(color: AppTheme.primaryPurple))
                .padding(.horizontal, 32)
            }
            .padding(.bottom, 50)
        }
        .background(AppTheme.backgroundLight)
    }
}

struct OnboardingPageView: View {
    let page: OnboardingPage
    @State private var isAnimating = false
    
    var body: some View {
        VStack(spacing: 28) {
            Spacer()
            
            // Illustration area
            ZStack {
                RoundedRectangle(cornerRadius: 30)
                    .fill(page.bgColor)
                    .frame(width: 260, height: 260)
                
                Image(systemName: page.systemImage)
                    .font(.system(size: 80))
                    .foregroundStyle(AppTheme.mainGradient)
                    .scaleEffect(isAnimating ? 1.0 : 0.8)
                    .opacity(isAnimating ? 1 : 0.5)
            }
            
            VStack(spacing: 12) {
                Text(page.title)
                    .font(.system(size: 26, weight: .bold, design: .rounded))
                    .foregroundColor(AppTheme.textPrimary)
                    .multilineTextAlignment(.center)
                
                Text(page.description)
                    .font(.system(size: 16, weight: .regular))
                    .foregroundColor(AppTheme.textSecondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)
            }
            
            Spacer()
            Spacer()
        }
        .onAppear {
            withAnimation(.easeOut(duration: 0.6)) {
                isAnimating = true
            }
        }
        .onDisappear { isAnimating = false }
    }
}
