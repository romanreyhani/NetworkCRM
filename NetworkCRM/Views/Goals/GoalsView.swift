import SwiftUI

struct GoalsView: View {
    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "Set Your Networking Goals",
                systemImage: "target",
                description: Text("Track your networking goals and milestones here.")
            )
            .navigationTitle("Goals")
        }
    }
}

#Preview {
    GoalsView()
}
