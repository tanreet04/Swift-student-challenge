import SwiftUI

struct RuleEngine {
    
    // MARK: - Correlation Insights
    static func getCorrelationInsight(from log: DietLog, skinType: SkinType) -> (title: String, insight: String, icon: String) {
        // Simple logic gates to simulate AI analysis
        
        if log.junkFoodLevel >= 3 && log.waterIntake < 5 {
            return (
                "Hydration Warning",
                "High junk food and low water intake is likely causing your current oil spike. Increase water by 3 cups today.",
                "drop.triangle.fill"
            )
        }
        
        if log.greensIntake <= 1 && skinType == .dry {
            return (
                "Nutrient Gap",
                "Lack of leafy greens may be reducing your skin's natural barrier. Try adding spinach to your dinner.",
                "leaf.fill"
            )
        }
        
        if log.waterIntake >= 8 && log.greensIntake >= 3 {
            return (
                "Routine Synergy",
                "Excellent! Your healthy diet is perfectly supporting your \(skinType.rawValue.lowercased()) skin's recovery today.",
                "sparkles"
            )
        }
        
        if log.proteinLevel < 2 {
            return (
                "Growth Alert",
                "Low protein intake can lead to hair thinning. Consider adding salmon or walnuts to your meals.",
                "arrow.down.circle.fill"
            )
        }
        
        if log.junkFoodLevel >= 4 {
            return (
                "Dietary Trigger",
                "Processed sugars can trigger inflammation. Expect some sensitivity or breakouts in the next 24 hours.",
                "exclamationmark.shield.fill"
            )
        }
        
        return (
            "Steady Progress",
            "Keep maintaining your habits! Consistent hydration is the best support for your products.",
            "checkmark.seal.fill"
        )
    }
    
    // MARK: - Environmental Recommendations
    static func getEnvironmentRecomendation(for env: EnvironmentType, skinType: SkinType) -> [String] {
        switch env {
        case .humid:
            return [
                "Switch to a gel-based moisturizer to prevent heaviness.",
                "Use a mattifying primer to control excess shine.",
                "Cleanse twice a day to remove sweat and moisture build-up."
            ]
        case .dry:
            return [
                "Apply a facial mist throughout the day for surface hydration.",
                "Use a richer cream at night to prevent trans-epidermal water loss.",
                "Avoid harsh foaming cleansers that strip natural oils."
            ]
        case .cold:
            return [
                "Use a ceramide-rich balm to protect from windburn and irritation.",
                "Shorten shower times to avoid stripping skin in low humidity.",
                "Add a facial oil as the final step in your evening routine."
            ]
        case .polluted:
            return [
                "Use a Vitamin C serum to fight free radical damage from urban smog.",
                "Double cleanse in the evening to ensure deep pore cleaning.",
                "Apply an antioxidant-rich sunscreen every morning."
            ]
        }
    }
}
