import SwiftUI

// MARK: - Enums

enum SkinType: String, CaseIterable, Identifiable, Sendable {
    case oily = "Oily"
    case dry = "Dry"
    case combination = "Combination"
    case normal = "Normal"
    
    var id: String { rawValue }
    
    var icon: String {
        switch self {
        case .oily: return "drop.fill"
        case .dry: return "sun.max.fill"
        case .combination: return "circle.lefthalf.filled"
        case .normal: return "checkmark.seal.fill"
        }
    }
    
    var color: Color {
        switch self {
        case .oily: return AppTheme.accentTeal
        case .dry: return AppTheme.accentCoral
        case .combination: return AppTheme.primaryPurple
        case .normal: return AppTheme.primaryPink
        }
    }
}

enum HairType: String, CaseIterable, Identifiable, Sendable {
    case oily = "Oily"
    case dry = "Dry"
    case curly = "Curly"
    case straight = "Straight"
    case damaged = "Damaged"
    
    var id: String { rawValue }
    
    var icon: String {
        switch self {
        case .oily: return "drop.fill"
        case .dry: return "wind"
        case .curly: return "fossil.shell"
        case .straight: return "line.horizontal.3"
        case .damaged: return "bandage.fill"
        }
    }
    
    var description: String {
        switch self {
        case .oily: return "Scalp produces excess sebum, leading to greasy roots and flat hair."
        case .dry: return "Lacks moisture and natural oils, often feeling rough or brittle."
        case .curly: return "Defined by S-shaped or spiral patterns, prone to frizz and dryness."
        case .straight: return "Lies flat with no natural curl, often shiny but can lack volume."
        case .damaged: return "Weakened by heat, chemicals, or environment; prone to breakage."
        }
    }
}

enum TimeOfDay: String, CaseIterable, Identifiable, Sendable {
    case morning = "Morning"
    case evening = "Evening"
    
    var id: String { rawValue }
    
    var icon: String {
        switch self {
        case .morning: return "sun.max.fill"
        case .evening: return "moon.fill"
        }
    }
    
    var color: Color {
        switch self {
        case .morning: return AppTheme.accentTeal
        case .evening: return AppTheme.primaryPurple
        }
    }
}

enum EnvironmentType: String, CaseIterable, Identifiable, Sendable {
    case humid = "Humid"
    case dry = "Dry"
    case cold = "Cold"
    case polluted = "Polluted"
    
    var id: String { rawValue }
    
    var icon: String {
        switch self {
        case .humid: return "cloud.rain.fill"
        case .dry: return "sun.max.fill"
        case .cold: return "thermometer.snowflake"
        case .polluted: return "aqi.high"
        }
    }
    
    var color: Color {
        switch self {
        case .humid: return AppTheme.accentTeal
        case .dry: return AppTheme.warningAmber
        case .cold: return AppTheme.primaryPurple
        case .polluted: return Color.gray
        }
    }
}

// MARK: - Data Models

struct UserProfile: Sendable {
    var name: String
    var skinType: SkinType
    var hairType: HairType
    var primaryHairIssue: HairIssue = .hairFall
    var currentEnvironment: EnvironmentType = .humid
    var recentDiet: DietLog = DietLog()
}


struct RoutineStep: Identifiable, Sendable {
    let id = UUID()
    let order: Int
    let name: String
    let description: String
    let timeOfDay: TimeOfDay
    var skinType: SkinType? = nil
    var hairType: HairType? = nil
    let duration: String
}

struct DailyTip: Identifiable, Sendable {
    let id = UUID()
    let title: String
    let description: String
    let icon: String
}

struct Product: Identifiable, Sendable {
    let id = UUID()
    let name: String
    let isSafe: Bool
    let skinType: SkinType
    let category: String
    let ingredients: [String]
    let rating: Double
    let verdict: String
}

struct OnboardingPage: Identifiable, Sendable {
    let id = UUID()
    let title: String
    let description: String
    let systemImage: String
    let bgColor: Color
}

struct QuizQuestion: Identifiable, Sendable {
    let id = UUID()
    let question: String
    let options: [String]
}

// MARK: - New Models

struct DietItem: Identifiable, Sendable {
    let id = UUID()
    let name: String
    let benefit: String
    let icon: String // SF Symbol
    let category: DietCategory
    let skinImpact: String // e.g., "Glow & Repair"
    let hairImpact: String // e.g., "Strength & Shine"
}

struct DietLog: Sendable {
    var waterIntake: Int = 0 // 0 to 10 cups
    var junkFoodLevel: Int = 0 // 0 to 5
    var greensIntake: Int = 0 // 0 to 5
    var proteinLevel: Int = 0 // 0 to 5
}

enum DietCategory: String, CaseIterable, Identifiable, Sendable {
    case superfoods = "Superfoods"
    case greens = "Greens"
    case fruits = "Fruits"
    case avoid = "Avoid"
    case mealPlan = "Meal Plan"
    
    var id: String { rawValue }
    
    var icon: String {
        switch self {
        case .superfoods: return "star.fill"
        case .greens: return "leaf.fill"
        case .fruits: return "applelogo"
        case .avoid: return "exclamationmark.octagon.fill"
        case .mealPlan: return "calendar"
        }
    }
    
    var color: Color {
        switch self {
        case .superfoods: return AppTheme.warningAmber
        case .greens: return AppTheme.accentTeal
        case .fruits: return AppTheme.accentCoral
        case .avoid: return Color.red
        case .mealPlan: return AppTheme.primaryPink
        }
    }
}

// MARK: - Meal Models

enum MealType: String, CaseIterable, Identifiable, Sendable {
    case breakfast = "Breakfast"
    case lunch = "Lunch"
    case dinner = "Dinner"
    case snack = "Snacks"
    
    var id: String { rawValue }
    
    var icon: String {
        switch self {
        case .breakfast: return "sunny.circle.fill"
        case .lunch: return "sun.max.circle.fill"
        case .dinner: return "moon.circle.fill"
        case .snack: return "mouth.fill"
        }
    }
}

struct Meal: Identifiable, Sendable {
    let id = UUID()
    let name: String
    let description: String
    let icon: String
    let calories: Int
    let protein: String
    let ingredients: [String]
    let type: MealType
}

struct DailyMealPlan: Identifiable, Sendable {
    let id = UUID()
    let name: String
    let goal: String
    let meals: [Meal]
}

struct SkinReminder: Identifiable, Sendable {
    let id = UUID()
    var title: String
    var time: Date
    var icon: String
    var isEnabled: Bool
    var timeOfDay: TimeOfDay
}


// MARK: - Hair Care Models

enum HairIssue: String, CaseIterable, Identifiable, Sendable {
    case hairFall = "Hair Fall"
    case frizz = "Frizz Control"
    case dandruff = "Dandruff"
    case breakage = "Breakage"
    case scalpOil = "Scalp Oil"
    
    var id: String { rawValue }
    
    var icon: String {
        switch self {
        case .hairFall: return "arrow.down.circle.fill"
        case .frizz: return "wind"
        case .dandruff: return "aqi.medium"
        case .breakage: return "scissors"
        case .scalpOil: return "drop.triangle.fill"
        }
    }
}

enum HairProductCategory: String, CaseIterable, Identifiable, Sendable {
    case shampoo = "Shampoo"
    case conditioner = "Conditioner"
    case serum = "Serum"
    case oil = "Hair Oil"
    case mask = "Hair Mask"
    
    var id: String { rawValue }
}

struct HairProduct: Identifiable, Sendable {
    let id = UUID()
    let name: String
    let category: HairProductCategory
    let benefit: String
    let scalpImpact: String
    let strengthImpact: String
    let hairType: HairType
    let hairIssue: HairIssue
    let rating: Double
    let icon: String
}

enum HairRoutineType: String, CaseIterable, Identifiable, Sendable {
    case morning = "Morning"
    case washDay = "Wash Day"
    case weekly = "Weekly Care"
    
    var id: String { rawValue }
    
    var icon: String {
        switch self {
        case .morning: return "sun.max.fill"
        case .washDay: return "shower.fill"
        case .weekly: return "calendar.badge.clock"
        }
    }
}

struct HairRoutineStep: Identifiable, Sendable {
    let id = UUID()
    let order: Int
    let name: String
    let description: String
    let routineType: HairRoutineType
    let hairType: HairType
    let duration: String
}
