import SwiftUI

struct ResultsView: View {
    @Binding var userProfile: UserProfile
    @State private var animateContent = false
    @State private var showMorningRoutine = true
    @State private var showEveningRoutine = true
    @State private var showHairRoutine = true
    @State private var showAvoidProducts = true
    
    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 22) {
                // Skin Type Badge
                skinTypeBadge
                
                // Morning Routine
                routineSection(timeOfDay: .morning, isExpanded: $showMorningRoutine)
                
                // Evening Routine
                routineSection(timeOfDay: .evening, isExpanded: $showEveningRoutine)
                
                // Hair Routine
                hairRoutineSection
                
                // Products to Avoid
                avoidSection
                
                // Retake button
                retakeButton
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 16)
        }
        .background(AppTheme.backgroundLight)
        .navigationTitle("Your Analysis")
        .navigationBarTitleDisplayMode(.large)
        .onAppear {
            withAnimation(.easeOut(duration: 0.5).delay(0.1)) {
                animateContent = true
            }
        }
    }
    
    // MARK: - Skin Type Badge
    private var skinTypeBadge: some View {
        HStack(spacing: 16) {
            ZStack {
                Circle()
                    .fill(userProfile.skinType.color.opacity(0.15))
                    .frame(width: 64, height: 64)
                Image(systemName: userProfile.skinType.icon)
                    .font(.system(size: 28))
                    .foregroundColor(userProfile.skinType.color)
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text("Your Skin Type")
                    .font(.system(size: 13))
                    .foregroundColor(AppTheme.textSecondary)
                
                Text(userProfile.skinType.rawValue)
                    .font(.system(size: 24, weight: .bold, design: .rounded))
                    .foregroundColor(userProfile.skinType.color)
                
                HStack(spacing: 6) {
                    Text("Hair:")
                        .font(.system(size: 13))
                        .foregroundColor(AppTheme.textSecondary)
                    Text(userProfile.hairType.rawValue)
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundColor(AppTheme.accentCoral)
                }
            }
            
            Spacer()
        }
        .padding(18)
        .cardStyle()
        .opacity(animateContent ? 1 : 0)
        .offset(y: animateContent ? 0 : 20)
    }
    

    
    // MARK: - Routine Section
    private func routineSection(timeOfDay: TimeOfDay, isExpanded: Binding<Bool>) -> some View {
        let steps = SampleData.routineFor(skinType: userProfile.skinType, timeOfDay: timeOfDay)
        
        return VStack(alignment: .leading, spacing: 12) {
            Button(action: { withAnimation { isExpanded.wrappedValue.toggle() } }) {
                HStack {
                    Image(systemName: timeOfDay.icon)
                        .foregroundColor(timeOfDay.color)
                    Text("\(timeOfDay.rawValue) Routine")
                        .font(.system(size: 16, weight: .bold, design: .rounded))
                        .foregroundColor(AppTheme.textPrimary)
                    
                    Spacer()
                    
                    Text("\(steps.count) steps")
                        .font(.system(size: 13))
                        .foregroundColor(AppTheme.textSecondary)
                    
                    Image(systemName: isExpanded.wrappedValue ? "chevron.up" : "chevron.down")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(AppTheme.textSecondary)
                }
            }
            
            if isExpanded.wrappedValue {
                ForEach(steps) { step in
                    HStack(spacing: 14) {
                        ZStack {
                            Circle()
                                .fill(timeOfDay.color.opacity(0.12))
                                .frame(width: 34, height: 34)
                            Text("\(step.order)")
                                .font(.system(size: 14, weight: .bold))
                                .foregroundColor(timeOfDay.color)
                        }
                        
                        VStack(alignment: .leading, spacing: 2) {
                            HStack(spacing: 8) {
                                Text(step.name)
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundColor(AppTheme.textPrimary)
                                
                                SpeechButton(text: "\(step.name). \(step.description)")
                            }
                            Text(step.description)
                                .font(.system(size: 12))
                                .foregroundColor(AppTheme.textSecondary)
                        }
                        
                        Spacer()
                        
                        Text(step.duration)
                            .font(.system(size: 11, weight: .medium))
                            .foregroundColor(timeOfDay.color)
                            .padding(.horizontal, 6)
                            .padding(.vertical, 3)
                            .background(timeOfDay.color.opacity(0.08))
                            .cornerRadius(6)
                    }
                }
                .transition(.opacity.combined(with: .move(edge: .top)))
            }
        }
        .padding(16)
        .cardStyle()
        .opacity(animateContent ? 1 : 0)
    }
    
    // MARK: - Hair Routine Section
    private var hairRoutineSection: some View {
        let steps = SampleData.routineSteps.filter { $0.hairType == userProfile.hairType }
            .sorted { $0.order < $1.order }
        
        return VStack(alignment: .leading, spacing: 12) {
            Button(action: { withAnimation { showHairRoutine.toggle() } }) {
                HStack {
                    Image(systemName: "comb.fill")
                        .foregroundColor(AppTheme.accentCoral)
                    Text("Hair Care Routine")
                        .font(.system(size: 16, weight: .bold, design: .rounded))
                        .foregroundColor(AppTheme.textPrimary)
                    
                    Spacer()
                    
                    Text("\(steps.count) steps")
                        .font(.system(size: 13))
                        .foregroundColor(AppTheme.textSecondary)
                    
                    Image(systemName: showHairRoutine ? "chevron.up" : "chevron.down")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(AppTheme.textSecondary)
                }
            }
            
            if showHairRoutine {
                ForEach(steps) { step in
                    HStack(spacing: 14) {
                        ZStack {
                            Circle()
                                .fill(AppTheme.accentCoral.opacity(0.12))
                                .frame(width: 34, height: 34)
                            Text("\(step.order)")
                                .font(.system(size: 14, weight: .bold))
                                .foregroundColor(AppTheme.accentCoral)
                        }
                        
                        VStack(alignment: .leading, spacing: 2) {
                            HStack(spacing: 8) {
                                Text(step.name)
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundColor(AppTheme.textPrimary)
                                
                                SpeechButton(text: "\(step.name). \(step.description)")
                            }
                            Text(step.description)
                                .font(.system(size: 12))
                                .foregroundColor(AppTheme.textSecondary)
                        }
                        
                        Spacer()
                        
                        Text(step.duration)
                            .font(.system(size: 11, weight: .medium))
                            .foregroundColor(AppTheme.accentCoral)
                            .padding(.horizontal, 6)
                            .padding(.vertical, 3)
                            .background(AppTheme.accentCoral.opacity(0.08))
                            .cornerRadius(6)
                    }
                }
                .transition(.opacity.combined(with: .move(edge: .top)))
            }
        }
        .padding(16)
        .cardStyle()
        .opacity(animateContent ? 1 : 0)
    }
    
    // MARK: - Avoid Section
    private var avoidSection: some View {
        let avoidProducts = SampleData.productsFor(skinType: userProfile.skinType, safe: false)
        
        return VStack(alignment: .leading, spacing: 12) {
            Button(action: { withAnimation { showAvoidProducts.toggle() } }) {
                HStack {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundColor(AppTheme.accentCoral)
                    Text("Products to Avoid")
                        .font(.system(size: 16, weight: .bold))
                        .foregroundColor(AppTheme.textPrimary)
                    Spacer()
                    Image(systemName: showAvoidProducts ? "chevron.up" : "chevron.down")
                        .font(.system(size: 12))
                        .foregroundColor(AppTheme.textSecondary)
                }
            }
            
            if showAvoidProducts {
                ForEach(avoidProducts) { product in
                    HStack(spacing: 12) {
                        Image(systemName: "exclamationmark.triangle.fill")
                            .font(.system(size: 14))
                            .foregroundColor(AppTheme.warningAmber)
                        
                        VStack(alignment: .leading, spacing: 2) {
                            Text(product.name)
                                .font(.system(size: 14, weight: .medium))
                                .foregroundColor(AppTheme.textPrimary)
                            Text(product.verdict)
                                .font(.system(size: 11))
                                .foregroundColor(AppTheme.textSecondary)
                                .lineLimit(2)
                        }
                        
                        Spacer()
                    }
                }
            }
        }
        .padding(16)
        .cardStyle()
        .opacity(animateContent ? 1 : 0)
    }
    
    // MARK: - Retake
    private var retakeButton: some View {
        NavigationLink {
            SkinQuizView(userProfile: $userProfile)
        } label: {
            HStack(spacing: 8) {
                Image(systemName: "arrow.counterclockwise")
                Text("Retake Quiz")
            }
        }
        .buttonStyle(PrimaryButtonStyle(color: AppTheme.accentTeal))
    }
}
