import SwiftUI

struct ContentView: View {
    @State private var selectedTab: AppTab = .today

    var body: some View {
        TabView(selection: $selectedTab) {
            ForEach(AppTab.allCases) { tab in
                tab.view
                    .tabItem {
                        Label(tab.title, systemImage: tab.icon)
                    }
                    .tag(tab)
            }
        }
    }
}

enum AppTab: String, CaseIterable, Identifiable {
    case today
    case contacts
    case meetings
    case goals

    var id: String { rawValue }

    var title: String {
        switch self {
        case .today: "Today"
        case .contacts: "Contacts"
        case .meetings: "Meetings"
        case .goals: "Goals"
        }
    }

    var icon: String {
        switch self {
        case .today: "sun.max.fill"
        case .contacts: "person.2.fill"
        case .meetings: "calendar"
        case .goals: "target"
        }
    }

    @ViewBuilder
    var view: some View {
        switch self {
        case .today: TodayView()
        case .contacts: ContactsView()
        case .meetings: MeetingsView()
        case .goals: GoalsView()
        }
    }
}

#Preview {
    ContentView()
}
