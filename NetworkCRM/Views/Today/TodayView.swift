import SwiftUI

struct TodayView: View {
    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "Your Day at a Glance",
                systemImage: "sun.max.fill",
                description: Text("Today's tasks, follow-ups, and reminders will appear here.")
            )
            .navigationTitle("Today")
        }
    }
}

#Preview {
    TodayView()
}
