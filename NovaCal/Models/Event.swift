import Foundation

struct Event: Identifiable, Codable {
    let id: UUID
    var title: String
    var startDate: Date
    var endDate: Date
    var location: String?
    var notes: String?
    var isProOnly: Bool = false
}

struct SubscriptionStatus: Codable {
    var isPro: Bool = false
    var expirationDate: Date?
}
