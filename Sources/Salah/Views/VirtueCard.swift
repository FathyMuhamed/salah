import SwiftUI

struct VirtueCard: View {
    let virtue: Virtue
    let language: Language
    let onShuffle: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(virtue.text(language))
                .font(.callout)
                .fixedSize(horizontal: false, vertical: true)
            HStack {
                Text(virtue.sourceText(language)).font(.caption).foregroundStyle(.secondary)
                Spacer()
                Button(action: onShuffle) { Image(systemName: "arrow.triangle.2.circlepath") }
                    .buttonStyle(.plain)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.quaternary.opacity(0.5), in: RoundedRectangle(cornerRadius: 10))
    }
}
