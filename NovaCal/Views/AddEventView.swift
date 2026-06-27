import SwiftUI

struct AddEventView: View {
    @ObservedObject var eventManager: EventManager
    @Environment(\.dismiss) var dismiss
    var isPro: Bool

    @State private var title = ""
    @State private var startDate = Date()
    @State private var endDate = Date().addingTimeInterval(3600)
    @State private var location = ""
    @State private var notes = ""

    var body: some View {
        NavigationStack {
            Form {
                Section("Event Details") {
                    TextField("Title", text: $title)
                    DatePicker("Starts", selection: $startDate)
                    DatePicker("Ends", selection: $endDate)
                }

                Section("Location & Notes") {
                    TextField("Location (optional)", text: $location)
                    TextField("Notes (optional)", text: $notes)
                }

                if !isPro && title.contains("AI") {
                    Section {
                        Text("⭐ Pro feature: Advanced AI event creation")
                            .foregroundStyle(.orange)
                    }
                }
            }
            .navigationTitle("New Event")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        let newEvent = Event(
                            id: UUID(),
                            title: title,
                            startDate: startDate,
                            endDate: endDate,
                            location: location.isEmpty ? nil : location,
                            notes: notes.isEmpty ? nil : notes,
                            isProOnly: false
                        )
                        eventManager.addEvent(newEvent)
                        dismiss()
                    }
                    .disabled(title.isEmpty)
                }
            }
        }
    }
}
