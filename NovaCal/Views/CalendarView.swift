import SwiftUI

struct CalendarView: View {
    @ObservedObject var eventManager: EventManager
    @ObservedObject var subscriptionManager: SubscriptionManager
    @State private var currentDate = Date()
    @State private var showingAddEvent = false

    var body: some View {
        NavigationStack {
            VStack {
                // Month navigation header
                HStack {
                    Button(action: {
                        currentDate = Calendar.current.date(byAdding: .month, value: -1, to: currentDate)!
                    }) {
                        Image(systemName: "chevron.left")
                    }
                    Spacer()
                    Text(currentDate.formatted(.dateTime.month(.wide).year()))
                        .font(.title2.bold())
                    Spacer()
                    Button(action: {
                        currentDate = Calendar.current.date(byAdding: .month, value: 1, to: currentDate)!
                    }) {
                        Image(systemName: "chevron.right")
                    }
                }
                .padding()

                // Calendar grid
                LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 7)) {
                    ForEach(daysInMonth(), id: \.self) { date in
                        Text("\(Calendar.current.component(.day, from: date))")
                            .frame(height: 40)
                            .background(hasEvents(on: date) ? Color.blue.opacity(0.2) : Color.clear)
                            .cornerRadius(8)
                    }
                }
                .padding()

                List {
                    ForEach(eventsForCurrentMonth()) { event in
                        EventRow(event: event)
                    }
                    .onDelete(perform: deleteEvents)
                }
            }
            .navigationTitle("NovaCal")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(action: { showingAddEvent = true }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingAddEvent) {
                AddEventView(eventManager: eventManager, isPro: subscriptionManager.isPro)
            }
        }
    }

    private func daysInMonth() -> [Date] {
        let interval = DateInterval(start: currentDate.startOfMonth(), end: currentDate.endOfMonth())
        return Calendar.current.generateDates(for: interval)
    }

    private func eventsForCurrentMonth() -> [Event] {
        let start = currentDate.startOfMonth()
        let end = currentDate.endOfMonth()
        return eventManager.events.filter { $0.startDate >= start && $0.startDate <= end }
    }

    private func hasEvents(on date: Date) -> Bool {
        eventsForCurrentMonth().contains { Calendar.current.isDate($0.startDate, inSameDayAs: date) }
    }

    private func deleteEvents(at offsets: IndexSet) {
        offsets.forEach { index in
            eventManager.deleteEvent(eventsForCurrentMonth()[index].id)
        }
    }
}
