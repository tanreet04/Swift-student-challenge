import SwiftUI

struct DietView: View {
    @StateObject private var viewModel: DietViewModel
    @State private var animateImpact = false
    
    init(userProfile: Binding<UserProfile>) {
        _viewModel = StateObject(wrappedValue: DietViewModel(userProfile: userProfile))
    }
    
    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 24) {
                    // 1. Impact Summary Header (Skin & Hair)
                    impactSummarySection
                    
                    // 2. Category Filter
                    categoryFilter
                    
                    // 4. Food Cards
                    foodListSection
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 30)
            }
            .background(AppTheme.backgroundLight)
            .navigationTitle("Diet & Care 🍎")
            .navigationBarTitleDisplayMode(.large)
        }
    }
    
    // MARK: - Impact Summary Section
    private var impactSummarySection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Daily Care Prediction")
                .font(.system(size: 14, weight: .bold))
                .foregroundColor(AppTheme.textSecondary)
                .padding(.horizontal, 4)
            
            HStack(spacing: 12) {
                ImpactSummaryCard(insight: viewModel.skinImpactSummary, title: "Skin Impact")
                ImpactSummaryCard(insight: viewModel.hairImpactSummary, title: "Hair Impact")
            }
        }
        .onAppear {
            withAnimation(.spring(response: 0.6, dampingFraction: 0.7).repeatForever(autoreverses: true)) {
                animateImpact = true
            }
        }
    }
    

    
    // MARK: - Category Filter
    private var categoryFilter: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                FilterPill(title: "All", isSelected: viewModel.selectedCategory == nil) {
                    viewModel.selectedCategory = nil
                }
                
                ForEach(DietCategory.allCases) { category in
                    FilterPill(title: category.rawValue, isSelected: viewModel.selectedCategory == category) {
                        viewModel.selectedCategory = category
                    }
                }
            }
            .padding(.horizontal, 4)
        }
    }
    
    // MARK: - Food List
    private var foodListSection: some View {
        VStack(spacing: 16) {
            ForEach(viewModel.filteredItems) { item in
                ModernDietCard(item: item)
            }
        }
    }
}

// MARK: - Supporting Views

struct ImpactSummaryCard: View {
    let insight: DietViewModel.ImpactInsight
    let title: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title.uppercased())
                .font(.system(size: 10, weight: .black))
                .foregroundColor(AppTheme.textSecondary.opacity(0.6))
            
            HStack(spacing: 8) {
                Image(systemName: insight.icon)
                    .font(.system(size: 18, weight: .bold))
                    .foregroundColor(insight.color == AppTheme.textSecondary ? AppTheme.primaryPurple : insight.color)
                
                Text(insight.title)
                    .font(.system(size: 16, weight: .black, design: .rounded))
                    .foregroundColor(Color(uiColor: .label)) // High contrast in both modes
            }
            
            Text(insight.description)
                .font(.system(size: 13, weight: .medium))
                .foregroundColor(Color(uiColor: .secondaryLabel))
                .lineLimit(3)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .frame(height: 120)
        .padding(16)
        .background(Color(uiColor: .secondarySystemBackground))
        .cornerRadius(22)
        .overlay(
            RoundedRectangle(cornerRadius: 22)
                .stroke(insight.color.opacity(0.3), lineWidth: 2)
        )
    }
}



struct ModernDietCard: View {
    let item: DietItem
    
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 16) {
                ZStack {
                    Circle()
                        .fill(item.category == .avoid ? Color.red.opacity(0.1) : item.category.color.opacity(0.15))
                        .frame(width: 48, height: 48)
                    Image(systemName: item.icon)
                        .font(.system(size: 20, weight: .bold))
                        .foregroundColor(item.category == .avoid ? Color.red : item.category.color)
                }
                
                VStack(alignment: .leading, spacing: 2) {
                    HStack {
                        Text(item.name)
                            .font(.system(size: 17, weight: .bold))
                            .foregroundColor(Color(uiColor: .label))
                        
                        if item.category == .avoid {
                            Text("AVOID")
                                .font(.system(size: 10, weight: .black))
                                .foregroundColor(.white)
                                .padding(.horizontal, 8)
                                .padding(.vertical, 3)
                                .background(Color.red)
                                .cornerRadius(6)
                                .accessibilityLabel("Avoid this food")
                        }
                    }
                    
                    Text(item.benefit)
                        .font(.system(size: 14))
                        .foregroundColor(Color(uiColor: .secondaryLabel))
                }
                
                Spacer()
            }
            
            HStack(spacing: 12) {
                ImpactLabel(title: "Skin", impact: item.skinImpact, icon: "sparkles", color: AppTheme.accentTeal)
                ImpactLabel(title: "Hair", impact: item.hairImpact, icon: "comb.fill", color: AppTheme.accentCoral)
            }
        }
        .padding(16)
        .background(item.category == .avoid ? Color.red.opacity(0.04) : Color(uiColor: .secondarySystemBackground))
        .cornerRadius(24)
        .overlay(
            RoundedRectangle(cornerRadius: 24)
                .stroke(item.category == .avoid ? Color.red.opacity(0.2) : Color.clear, lineWidth: 2)
        )
    }
}

struct ImpactLabel: View {
    let title: String
    let impact: String
    let icon: String
    let color: Color
    
    var body: some View {
        HStack(spacing: 4) {
            Image(systemName: icon)
                .font(.system(size: 10))
            Text(title)
                .font(.system(size: 10, weight: .bold))
            Text(impact)
                .font(.system(size: 10))
                .lineLimit(1)
        }
        .foregroundColor(color)
        .padding(.horizontal, 10)
        .padding(.vertical, 6)
        .background(color.opacity(0.08))
        .cornerRadius(8)
    }
}

struct FilterPill: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(isSelected ? .white : AppTheme.textSecondary)
                .padding(.horizontal, 16)
                .padding(.vertical, 10)
                .background(isSelected ? AppTheme.primaryPurple : Color.white)
                .cornerRadius(14)
                .shadow(color: Color.black.opacity(isSelected ? 0.1 : 0.02), radius: 5)
        }
    }
}
