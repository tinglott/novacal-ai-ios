import SwiftUI

struct ContentView: View {
    @StateObject private var subscriptionManager = SubscriptionManager()
    @StateObject private var eventManager = EventManager()
    @State private var selectedTab = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            CalendarView(eventManager: eventManager, subscriptionManager: subscriptionManager)
                .tabItem {
                    Label("Calendar", systemImage: "calendar")
                }
                .tag(0)

            ScheduleView(eventManager: eventManager, subscriptionManager: subscriptionManager)
                .tabItem {
                    Label("Schedule", systemImage: "clock")
                }
                .tag(1)

            AIAssistantView(subscriptionManager: subscriptionManager)
                .tabItem {
                    Label("AI", systemImage: "sparkles")
                }
                .tag(2)

            MoreView(subscriptionManager: subscriptionManager)
                .tabItem {
                    Label("More", systemImage: "ellipsis")
                }
                .tag(3)
        }
        .environmentObject(subscriptionManager)
        .environmentObject(eventManager)
    }
}
