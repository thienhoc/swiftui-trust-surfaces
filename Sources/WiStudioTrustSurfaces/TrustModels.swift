import Foundation

public struct ConfidenceField: Identifiable, Sendable, Equatable {
    public let id: String
    public let label: String
    public let value: String?
    public let confidence: Double

    public init(id: String, label: String, value: String?, confidence: Double) {
        self.id = id
        self.label = label
        self.value = value
        self.confidence = min(max(confidence, 0), 1)
    }

    public var needsReview: Bool { confidence < 0.75 }
    public var percentText: String { "\(Int(confidence * 100))%" }
}

public struct EvidenceRow: Identifiable, Sendable, Equatable {
    public let id: String
    public let field: ConfidenceField
    public let source: String

    public init(id: String, field: ConfidenceField, source: String) {
        self.id = id
        self.field = field
        self.source = source
    }
}
