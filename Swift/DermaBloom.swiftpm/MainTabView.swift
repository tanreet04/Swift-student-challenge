import SwiftUI

struct MainTabView: View {
    @Binding var userProfile: UserProfile
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            HomeView(userProfile: $userProfile)
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
                .tag(0)
                .accessibilityLabel("Home Tab")
            
            RoutineView(userProfile: $userProfile)
                .tabItem {
                    Label("Skin Care", systemImage: "face.smiling.fill")
                }
                .tag(1)
                .accessibilityLabel("Skin Care Tab")
            
            HairView(userProfile: $userProfile)
                .tabItem {
                    Label("Hair Care", systemImage: "sparkles.rectangle.stack.fill")
                }
                .tag(2)
                .accessibilityLabel("Hair Care Tab")
            
            DietView(userProfile: $userProfile)
                .tabItem {
                    Label("Diet", systemImage: "leaf.fill")
                }
                .tag(3)
                .accessibilityLabel("Diet Tab")
            
            NavigationStack {
                ScanProductView(skinType: userProfile.skinType)
            }
            .tabItem {
                Label("Scan", systemImage: "camera.viewfinder")
            }
            .tag(4)
            .accessibilityLabel("Scan Product Tab")
        }
        .animation(.spring(response: 0.3, dampingFraction: 0.7), value: selectedTab)
        .tint(AppTheme.primaryPurple)
    }
}
