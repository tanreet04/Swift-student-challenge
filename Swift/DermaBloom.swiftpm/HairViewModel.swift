import SwiftUI

@MainActor
class HairViewModel: ObservableObject {
    var userProfile: Binding<UserProfile>
    
    @Published var selectedRoutineType: HairRoutineType = .morning
    @Published var selectedHairIssue: HairIssue = .hairFall
    
    init(userProfile: Binding<UserProfile>) {
        self.userProfile = userProfile
        // Sync with profile if applicable
        self.selectedHairIssue = userProfile.wrappedValue.primaryHairIssue
    }
    
    // MARK: - Filtered Data
    
    var filteredRoutineSteps: [HairRoutineStep] {
        SampleData.hairRoutineSteps.filter {
            $0.routineType == selectedRoutineType && 
            $0.hairType == userProfile.wrappedValue.hairType
        }
        .sorted { $0.order < $1.order }
    }
    
    var recommendedProducts: [HairProduct] {
        // Show products that match the hair type. 
        // We can sort them to put the ones matching the selected issue first if needed.
        SampleData.hairProducts.filter {
            $0.hairType == userProfile.wrappedValue.hairType
        }
        .sorted { p1, p2 in
            if p1.hairIssue == selectedHairIssue && p2.hairIssue != selectedHairIssue {
                return true
            }
            return false
        }
    }
    
    // MARK: - Actions
    
    func updatePrimaryIssue(_ issue: HairIssue) {
        selectedHairIssue = issue
        userProfile.wrappedValue.primaryHairIssue = issue
    }
}
