import SwiftUI

struct ScheduleView: View {
    @ObservedObject var eventManager: EventManager
    @ObservedObject var subscriptionManager: SubscriptionManager

    var body: some View {
        NavigationStack {
            List(eventManager.events.sorted(by: { $0.startDate < $1.startDate })) { event in
                EventRow(event: event)
            }
            .navigationTitle("Today's Schedule")
        }
    }
}
