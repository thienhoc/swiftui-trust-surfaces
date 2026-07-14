import SwiftUI

public struct TrustSurfaceDemo: View {
    private let theme = CalmTrustTheme()
    private let rows = [
        EvidenceRow(
            id: "name",
            field: ConfidenceField(id: "name", label: "Name", value: "Example product", confidence: 0.93),
            source: "Visible label"
        ),
        EvidenceRow(
            id: "expiry",
            field: ConfidenceField(id: "expiry", label: "Expiry", value: nil, confidence: 0.42),
            source: "Not visible — confirm manually"
        )
    ]

    public init() {}

    public var body: some View {
        ZStack {
            TrustAtmosphere(theme: theme)
            ScrollView {
                VStack(alignment: .leading, spacing: 12) {
                    Text("Review before saving")
                        .font(.title2.bold())
                    ForEach(rows) { row in
                        VStack(alignment: .leading, spacing: 6) {
                            HStack {
                                Text(row.field.label).foregroundStyle(.secondary)
                                Spacer()
                                Text(row.field.percentText)
                                    .font(.caption.weight(.semibold))
                                    .foregroundStyle(row.field.needsReview ? .orange : theme.accent)
                            }
                            Text(row.field.value ?? "Unknown")
                                .font(.body.weight(.medium))
                            Text(row.source)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                        .padding(16)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .trustSurface(theme)
                    }
                    Button("Save") {}
                        .buttonStyle(.borderedProminent)
                        .tint(theme.accent)
                        .padding(.top, 8)
                }
                .padding(20)
            }
        }
    }
}

#Preview {
    TrustSurfaceDemo()
}
