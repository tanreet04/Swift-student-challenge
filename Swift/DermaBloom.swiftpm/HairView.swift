import SwiftUI

struct HairView: View {
    @StateObject private var viewModel: HairViewModel
    @State private var animateItems = false
    
    init(userProfile: Binding<UserProfile>) {
        _viewModel = StateObject(wrappedValue: HairViewModel(userProfile: userProfile))
    }
    
    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 24) {
                    hairProfileHeader
                    
                    issueSelector
                    
                    routineSection
                    
                    productSection
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 30)
            }
            .background(Color(uiColor: .systemBackground))
            .navigationTitle("Hair Care 💇‍♀️")
            .onAppear {
                withAnimation { animateItems = true }
            }
        }
    }
    
    // MARK: - Header
    private var hairProfileHeader: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack(spacing: 12) {
                ZStack {
                    Circle()
                        .fill(AppTheme.accentCoral.opacity(0.15))
                        .frame(width: 50, height: 50)
                    Image(systemName: viewModel.userProfile.wrappedValue.hairType.icon)
                        .font(.system(size: 24))
                        .foregroundColor(AppTheme.accentCoral)
                }
                .accessibilityHidden(true)
                
                VStack(alignment: .leading, spacing: 4) {
                    Text("Hair Type: \(viewModel.userProfile.wrappedValue.hairType.rawValue)")
                        .font(.system(size: 18, weight: .bold, design: .rounded))
                        .foregroundColor(Color(uiColor: .label))
                    
                    Text("Personalized Care Plan")
                        .font(.system(size: 14))
                        .foregroundColor(Color(uiColor: .secondaryLabel))
                }
                .accessibilityElement(children: .combine)
                .accessibilityLabel("Hair Type: \(viewModel.userProfile.wrappedValue.hairType.rawValue). Personalized Care Plan.")
            }
            
            Text(viewModel.userProfile.wrappedValue.hairType.description)
                .font(.system(size: 14))
                .foregroundColor(Color(uiColor: .secondaryLabel))
                .padding(.horizontal, 4)
                .lineSpacing(4)
        }
        .padding(.top, 16)
    }
    
    // MARK: - Issue Selector
    private var issueSelector: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Primary Concern")
                .font(.system(size: 16, weight: .bold))
                .foregroundColor(Color(uiColor: .label))
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(HairIssue.allCases) { issue in
                        Button(action: { viewModel.updatePrimaryIssue(issue) }) {
                            HStack(spacing: 8) {
                                Image(systemName: issue.icon)
                                    .font(.system(size: 14))
                                Text(issue.rawValue)
                                    .font(.system(size: 14, weight: .semibold))
                            }
                            .padding(.horizontal, 16)
                            .padding(.vertical, 10)
                            .background(viewModel.selectedHairIssue == issue ? AppTheme.accentCoral : Color(uiColor: .secondarySystemBackground))
                            .foregroundColor(viewModel.selectedHairIssue == issue ? .white : Color(uiColor: .secondaryLabel))
                            .cornerRadius(12)
                        }
                        .accessibilityLabel(issue.rawValue)
                        .accessibilityAddTraits(viewModel.selectedHairIssue == issue ? [.isSelected] : [])
                        .accessibilityHint("Select to update your primary hair concern")
                    }
                }
            }
        }
    }
    
    // MARK: - Routine Section
    private var routineSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Routine Steps")
                .font(.system(size: 16, weight: .bold))
                .foregroundColor(Color(uiColor: .label))
            
            HStack(spacing: 12) {
                ForEach(HairRoutineType.allCases) { type in
                    Button(action: { viewModel.selectedRoutineType = type }) {
                        Label(type.rawValue, systemImage: type.icon)
                            .font(.system(size: 12, weight: .bold))
                            .padding(.vertical, 8)
                            .frame(maxWidth: .infinity)
                            .background(viewModel.selectedRoutineType == type ? AppTheme.primaryPurple : Color(uiColor: .secondarySystemBackground))
                            .foregroundColor(viewModel.selectedRoutineType == type ? .white : Color(uiColor: .secondaryLabel))
                            .cornerRadius(10)
                    }
                    .accessibilityLabel("\(type.rawValue) routine")
                    .accessibilityAddTraits(viewModel.selectedRoutineType == type ? [.isSelected] : [])
                }
            }
            
            VStack(spacing: 12) {
                ForEach(viewModel.filteredRoutineSteps) { step in
                    HairStepCard(step: step)
                }
            }
        }
    }
    
    // MARK: - Product Section
    private var productSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Recommended Products")
                .font(.system(size: 16, weight: .bold))
                .foregroundColor(Color(uiColor: .label))
            
            VStack(spacing: 16) {
                ForEach(viewModel.recommendedProducts) { product in
                    HairProductCard(product: product)
                }
            }
        }
    }
}

struct HairStepCard: View {
    let step: HairRoutineStep
    
    var body: some View {
        HStack(spacing: 16) {
            ZStack {
                Circle()
                    .fill(AppTheme.primaryPurple.opacity(0.1))
                    .frame(width: 36, height: 36)
                Text("\(step.order)")
                    .font(.system(size: 15, weight: .bold))
                    .foregroundColor(AppTheme.primaryPurple)
            }
            .accessibilityHidden(true)
            
            VStack(alignment: .leading, spacing: 2) {
                Text(step.name)
                    .font(.system(size: 15, weight: .bold))
                    .foregroundColor(Color(uiColor: .label))
                Text(step.description)
                    .font(.system(size: 12))
                    .foregroundColor(Color(uiColor: .secondaryLabel))
            }
            
            Spacer()
            
            Text(step.duration)
                .font(.system(size: 11, weight: .medium))
                .foregroundColor(AppTheme.primaryPurple)
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(AppTheme.primaryPurple.opacity(0.08))
                .cornerRadius(6)
        }
        .padding(14)
        .background(Color(uiColor: .secondarySystemBackground))
        .cornerRadius(16)
        .accessibilityElement(children: .combine)
        .accessibilityLabel("Step \(step.order): \(step.name). \(step.description). Duration: \(step.duration)")
    }
}

struct HairProductCard: View {
    let product: HairProduct
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 12) {
                ZStack {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(AppTheme.accentCoral.opacity(0.1))
                        .frame(width: 44, height: 44)
                    Image(systemName: product.icon)
                        .foregroundColor(AppTheme.accentCoral)
                }
                .accessibilityHidden(true)
                
                VStack(alignment: .leading, spacing: 2) {
                    Text(product.name)
                        .font(.system(size: 16, weight: .bold))
                        .foregroundColor(Color(uiColor: .label))
                    Text(product.category.rawValue)
                        .font(.system(size: 12))
                        .foregroundColor(Color(uiColor: .secondaryLabel))
                }
                
                Spacer()
                
                HStack(spacing: 4) {
                    Image(systemName: "star.fill")
                        .font(.system(size: 10))
                        .foregroundColor(.orange)
                    Text(String(format: "%.1f", product.rating))
                        .font(.system(size: 12, weight: .bold))
                        .foregroundColor(Color(uiColor: .secondaryLabel))
                }
            }
            
            Text(product.benefit)
                .font(.system(size: 13))
                .foregroundColor(Color(uiColor: .label))
            
            HStack(spacing: 12) {
                ImpactPill(title: "Scalp", value: product.scalpImpact, color: .blue)
                ImpactPill(title: "Strength", value: product.strengthImpact, color: .orange)
            }
        }
        .padding(16)
        .background(Color(uiColor: .secondarySystemBackground))
        .cornerRadius(20)
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(product.name). \(product.category.rawValue). Benefit: \(product.benefit). Scalp impact: \(product.scalpImpact). Strength impact: \(product.strengthImpact). Rating \(product.rating) stars.")
    }
}

struct ImpactPill: View {
    let title: String
    let value: String
    let color: Color
    
    var body: some View {
        HStack(spacing: 4) {
            Text(title + ":")
                .font(.system(size: 10, weight: .bold))
            Text(value)
                .font(.system(size: 10))
        }
        .foregroundColor(color)
        .padding(.horizontal, 8)
        .padding(.vertical, 4)
        .background(color.opacity(0.1))
        .cornerRadius(6)
    }
}
