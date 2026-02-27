import SwiftUI

struct RoutineView: View {
    @Binding var userProfile: UserProfile
    @State private var selectedTime: TimeOfDay = .morning
    @State private var routineType: RoutineType = .skin
    @State private var animateSteps = false
    @State private var reminders: [SkinReminder] = SampleData.defaultReminders()
    @State private var showReminders = false
    
    enum RoutineType: String, CaseIterable, Identifiable {
        case skin = "Skin"
        case hair = "Hair"
        var id: String { rawValue }
        var icon: String { self == .skin ? "face.smiling" : "sparkles.rectangle.stack" }
    }
    
    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 22) {
                    // Skin Type Indicator
                    skinTypeHeader
                    
                    // Time Toggle
                    VStack(spacing: 16) {
                        timeToggle
                    }
                    
                    // Steps
                    routineSteps
                    
                    // Reminders Section
                    remindersSection
                    
                    // Products Section
                    productsSection
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 30)
            }
            .background(AppTheme.backgroundLight)
            .navigationTitle("My Routine")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(action: { withAnimation { showReminders.toggle() } }) {
                        Image(systemName: "bell.badge.fill")
                            .font(.system(size: 18))
                            .foregroundStyle(AppTheme.mainGradient)
                    }
                }
            }
            .onAppear {
                withAnimation(.easeOut(duration: 0.4).delay(0.2)) {
                    animateSteps = true
                }
            }
        }
    }
    
    // MARK: - Skin Type Header
    private var skinTypeHeader: some View {
        HStack(spacing: 10) {
            Image(systemName: userProfile.skinType.icon)
                .font(.system(size: 18))
                .foregroundColor(userProfile.skinType.color)
            
            Text("\(userProfile.skinType.rawValue) Skin Routine")
                .font(.system(size: 18, weight: .bold, design: .rounded))
                .foregroundColor(AppTheme.textPrimary)
        }
        .padding(.top, 8)
    }
    

    
    // MARK: - Time Toggle
    private var timeToggle: some View {
        HStack(spacing: 0) {
            ForEach(TimeOfDay.allCases) { time in
                Button(action: {
                    withAnimation(.easeInOut(duration: 0.3)) {
                        selectedTime = time
                        animateSteps = false
                    }
                    Task {
                        try? await Task.sleep(for: .milliseconds(100))
                        withAnimation(.easeOut(duration: 0.4)) {
                            animateSteps = true
                        }
                    }
                }) {
                    HStack(spacing: 8) {
                        Image(systemName: time.icon)
                            .font(.system(size: 14))
                        Text(time.rawValue)
                            .font(.system(size: 15, weight: .semibold))
                    }
                    .foregroundColor(selectedTime == time ? .white : AppTheme.textSecondary)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(
                        selectedTime == time
                        ? AnyShapeStyle(AppTheme.mainGradient)
                        : AnyShapeStyle(Color.clear)
                    )
                    .cornerRadius(14)
                }
            }
        }
        .background(Color.white)
        .cornerRadius(14)
        .shadow(color: AppTheme.primaryPurple.opacity(0.06), radius: 6, x: 0, y: 3)
    }
    
    // MARK: - Routine Type Toggle
    private var routineTypeToggle: some View {
        HStack(spacing: 12) {
            ForEach(RoutineType.allCases) { type in
                Button(action: {
                    withAnimation(.spring()) {
                        routineType = type
                    }
                }) {
                    HStack(spacing: 8) {
                        Image(systemName: type.icon)
                        Text(type.rawValue + " Care")
                    }
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(routineType == type ? .white : AppTheme.primaryPurple)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 10)
                    .background(routineType == type ? AppTheme.primaryPurple : AppTheme.primaryPurple.opacity(0.1))
                    .cornerRadius(12)
                }
            }
            Spacer()
        }
    }
    
    // MARK: - Routine Steps
    private var routineSteps: some View {
        let steps = SampleData.routineFor(skinType: userProfile.skinType, timeOfDay: selectedTime)
        
        return VStack(spacing: 12) {
            if steps.isEmpty {
                VStack(spacing: 12) {
                    Image(systemName: "clipboard")
                        .font(.system(size: 40))
                        .foregroundColor(AppTheme.textSecondary.opacity(0.5))
                    Text("No Steps Found")
                        .font(.system(size: 18, weight: .bold))
                    Text("No routine steps defined for this selection.")
                        .font(.system(size: 14))
                        .foregroundColor(AppTheme.textSecondary)
                        .multilineTextAlignment(.center)
                }
                .padding(.vertical, 40)
                .frame(maxWidth: .infinity)
            } else {
                ForEach(Array(steps.enumerated()), id: \.element.id) { index, step in
                    EnhancedRoutineStepCard(step: step)
                        .opacity(animateSteps ? 1 : 0)
                        .offset(y: animateSteps ? 0 : 15)
                        .animation(
                            .easeOut(duration: 0.4).delay(Double(index) * 0.08),
                            value: animateSteps
                        )
                }
            }
        }
    }
    
    // MARK: - Reminders Section
    private var remindersSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                Image(systemName: "bell.fill")
                    .font(.system(size: 16))
                    .foregroundColor(AppTheme.warningAmber)
                Text("Reminders")
                    .font(.system(size: 16, weight: .bold, design: .rounded))
                    .foregroundColor(AppTheme.textPrimary)
                Spacer()
            }
            
            ForEach($reminders) { $reminder in
                ReminderRow(reminder: $reminder)
            }
        }
        .padding(16)
        .cardStyle()
        .opacity(animateSteps ? 1 : 0)
    }
    
    // MARK: - Products Section
    private var productsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Recommended Products")
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(AppTheme.textPrimary)
            
            let safeProducts = SampleData.productsFor(skinType: userProfile.skinType, safe: true)
            ForEach(safeProducts.prefix(3)) { product in
                HStack(spacing: 12) {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(AppTheme.accentTeal)
                        .font(.system(size: 16))
                    
                    VStack(alignment: .leading, spacing: 2) {
                        Text(product.name)
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(AppTheme.textPrimary)
                        Text(product.verdict)
                            .font(.system(size: 11))
                            .foregroundColor(AppTheme.textSecondary)
                            .lineLimit(1)
                    }
                    
                    Spacer()
                    
                    HStack(spacing: 3) {
                        Image(systemName: "star.fill")
                            .font(.system(size: 10))
                            .foregroundColor(AppTheme.warningAmber)
                        Text(String(format: "%.1f", product.rating))
                            .font(.system(size: 11, weight: .medium))
                            .foregroundColor(AppTheme.textSecondary)
                    }
                }
            }
        }
        .padding(16)
        .cardStyle()
        .opacity(animateSteps ? 1 : 0)
    }
}

// MARK: - Enhanced Routine Step Card

struct EnhancedRoutineStepCard: View {
    let step: RoutineStep
    
    var body: some View {
        HStack(spacing: 16) {
            ZStack {
                Circle()
                    .fill(AppTheme.mainGradient)
                    .frame(width: 40, height: 40)
                Text("\(step.order)")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(.white)
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(step.name)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(AppTheme.textPrimary)
                Text(step.description)
                    .font(.system(size: 12))
                    .foregroundColor(AppTheme.textSecondary)
                    .lineLimit(2)
            }
            
            Spacer()
            
            // Duration badge
            Text(step.duration)
                .font(.system(size: 11, weight: .medium))
                .foregroundColor(AppTheme.primaryPurple)
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(AppTheme.primaryPurple.opacity(0.08))
                .cornerRadius(8)
        }
        .padding(16)
        .cardStyle()
    }
}

// MARK: - Reminder Row

struct ReminderRow: View {
    @Binding var reminder: SkinReminder
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: reminder.icon)
                .font(.system(size: 16))
                .foregroundColor(reminder.isEnabled ? reminder.timeOfDay.color : AppTheme.textSecondary)
                .frame(width: 24)
            
            VStack(alignment: .leading, spacing: 2) {
                Text(reminder.title)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(AppTheme.textPrimary)
                
                Text(timeString(reminder.time))
                    .font(.system(size: 12))
                    .foregroundColor(AppTheme.textSecondary)
            }
            
            Spacer()
            
            Toggle("", isOn: $reminder.isEnabled)
                .tint(AppTheme.primaryPurple)
                .labelsHidden()
        }
        .padding(.vertical, 4)
    }
    
    private func timeString(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }
}
