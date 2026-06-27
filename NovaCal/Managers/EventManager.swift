import Foundation
import SwiftUI

@MainActor
class EventManager: ObservableObject {
    @Published var events: [Event] = []
    @AppStorage("events") private var savedEventsData: Data?

    init() {
        loadEvents()
    }

    func loadEvents() {
        if let data = savedEventsData,
           let decoded = try? JSONDecoder().decode([Event].self, from: data) {
            self.events = decoded
        }
    }

    func saveEvents() {
        if let encoded = try? JSONEncoder().encode(events) {
            savedEventsData = encoded
        }
    }

    func addEvent(_ event: Event) {
        events.append(event)
        saveEvents()
    }

    func deleteEvent(_ id: UUID) {
        events.removeAll { $0.id == id }
        saveEvents()
    }

    func updateEvent(_ event: Event) {
        if let index = events.firstIndex(where: { $0.id == event.id }) {
            events[index] = event
            saveEvents()
        }
    }
}
