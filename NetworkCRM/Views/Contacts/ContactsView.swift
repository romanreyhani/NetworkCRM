import SwiftUI

struct ContactsView: View {
    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "No Contacts Yet",
                systemImage: "person.2.fill",
                description: Text("Add people to your network to start building relationships.")
            )
            .navigationTitle("Contacts")
        }
    }
}

#Preview {
    ContactsView()
}
