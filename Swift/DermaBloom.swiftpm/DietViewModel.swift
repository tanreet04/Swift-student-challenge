import SwiftUI

@MainActor
class DietViewModel: ObservableObject {
    var userProfile: Binding<UserProfile>
    
    @Published var selectedCategory: DietCategory? = nil
    
    init(userProfile: Binding<UserProfile>) {
        self.userProfile = userProfile
    }
    
    var filteredItems: [DietItem] {
        if let category = selectedCategory {
            return SampleData.dietItems.filter { $0.category == category }
        }
        return SampleData.dietItems
    }
    
    // MARK: - Rule-Based Insights
    
    struct ImpactInsight {
        let title: String
        let description: String
        let color: Color
        let icon: String
    }
    
    var skinImpactSummary: ImpactInsight {
        let log = userProfile.wrappedValue.recentDiet
        
        if log.junkFoodLevel >= 3 {
            return ImpactInsight(
                title: "Excess Sebum Risk",
                description: "High junk intake may trigger oil spikes and breakouts.",
                color: AppTheme.accentCoral,
                icon: "exclamationmark.triangle.fill"
            )
        } else if log.waterIntake >= 7 && log.greensIntake >= 3 {
            return ImpactInsight(
                title: "Maximum Glow",
                description: "Perfect hydration and nutrients! Your skin's repair barrier is peak.",
                color: AppTheme.accentTeal,
                icon: "sparkles"
            )
        } else if log.waterIntake < 4 {
            return ImpactInsight(
                title: "Dryness Warning",
                description: "Low water intake. expect dullness and increased fine lines.",
                color: AppTheme.warningAmber,
                icon: "drop.fill"
            )
        }
        
        return ImpactInsight(
            title: "Steady Intake",
            description: "Maintain your current intake for balanced skin health.",
            color: AppTheme.textSecondary,
            icon: "checkmark.circle.fill"
        )
    }
    
    var hairImpactSummary: ImpactInsight {
        let log = userProfile.wrappedValue.recentDiet
        
        if log.proteinLevel < 2 {
            return ImpactInsight(
                title: "Hair Fall Risk",
                description: "Low protein detected. This may weaken follicles and cause shedding.",
                color: AppTheme.accentCoral,
                icon: "arrow.down.circle.fill"
            )
        } else if log.junkFoodLevel >= 4 {
            return ImpactInsight(
                title: "Scalp Imbalance",
                description: "High sugar/oil intake can cause itchy or oily scalp conditions.",
                color: AppTheme.warningAmber,
                icon: "comb.fill"
            )
        } else if log.greensIntake >= 4 {
            return ImpactInsight(
                title: "Follicle Strength",
                description: "Iron and minerals from greens are boosting hair growth today.",
                color: AppTheme.accentTeal,
                icon: "leaf.fill"
            )
        }
        
        return ImpactInsight(
            title: "Balanced Scalp",
            description: "Your hair follicles have adequate support for normal growth.",
            color: AppTheme.textSecondary,
            icon: "checkmark.shield.fill"
        )
    }
}
