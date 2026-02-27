import SwiftUI

struct AppTheme {
    // MARK: - Colors
    static let primaryPurple = Color(hex: "7B68EE")
    static let primaryPink = Color(hex: "E091D3")
    static let accentTeal = Color(hex: "42B5AC")
    static let accentCoral = Color(hex: "F07167")
    static let warningAmber = Color(hex: "F5A623")
    static let backgroundLight = Color(hex: "F7F5FA")
    static let textPrimary = Color(hex: "2D2B3D")
    static let textSecondary = Color(hex: "8E8BA3")
    static let cardWhite = Color.white
    
    // MARK: - Gradients
    static let mainGradient = LinearGradient(
        colors: [primaryPurple, primaryPink],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    
    static let splashGradient = LinearGradient(
        colors: [
            Color(hex: "8B7CF6"),
            Color(hex: "C084E4"),
            Color(hex: "E091D3")
        ],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    
    static let headerGradient = LinearGradient(
        colors: [
            primaryPurple.opacity(0.15),
            primaryPink.opacity(0.08),
            backgroundLight
        ],
        startPoint: .top,
        endPoint: .bottom
    )
}

// MARK: - Color Extension

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 6:
            (a, r, g, b) = (255, (int >> 16) & 0xFF, (int >> 8) & 0xFF, int & 0xFF)
        case 8:
            (a, r, g, b) = ((int >> 24) & 0xFF, (int >> 16) & 0xFF, (int >> 8) & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}

// MARK: - View Modifiers

struct CardModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .background(Color.white)
            .cornerRadius(16)
            .shadow(color: AppTheme.primaryPurple.opacity(0.08), radius: 8, x: 0, y: 4)
    }
}

struct PrimaryButtonStyle: ButtonStyle {
    let color: Color
    
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 17, weight: .semibold))
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .frame(height: 56)
            .background(color)
            .cornerRadius(16)
            .scaleEffect(configuration.isPressed ? 0.97 : 1.0)
            .animation(.easeInOut(duration: 0.15), value: configuration.isPressed)
    }
}

extension View {
    func cardStyle() -> some View {
        modifier(CardModifier())
    }
}
