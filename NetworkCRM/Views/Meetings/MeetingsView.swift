import SwiftUI

struct MeetingsView: View {
    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "No Meetings Scheduled",
                systemImage: "calendar",
                description: Text("Your upcoming meetings and past notes will show up here.")
            )
            .navigationTitle("Meetings")
        }
    }
}

#Preview {
    MeetingsView()
}
