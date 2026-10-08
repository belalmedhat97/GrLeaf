import SwiftUI

struct SelectionMenu: View {
    let model: SelectionMenuModel
    let onSelect: (SelectionMenuOption) -> Void

    private var selectedTitle: String {
        model.options.first(where: { $0.id == model.selectedID })?.title
            ?? model.placeholder
    }

    var body: some View {
        Menu {
            ForEach(model.options) { option in
                Button(option.title) {
                    onSelect(option)
                }
            }
        } label: {
            HStack(spacing: Tokens.Layout.size(.twelve)) {
                Image(systemName: model.systemImage)
                    .font(.title2)
                    .frame(width: Tokens.Layout.size(.thirtyTwo))

                VStack(alignment: .leading, spacing: Tokens.Layout.size(.two)) {
                    Text(model.title)
                        .font(.caption)
                        .foregroundStyle(.secondary)

                    Text(selectedTitle)
                        .font(.headline)
                        .foregroundStyle(.primary)
                        .lineLimit(1)
                }

                Spacer(minLength: Tokens.Layout.size(.eight))

                Image(systemName: "chevron.down")
                    .font(.subheadline.weight(.semibold))
            }
            .contentShape(.rect)
            .padding(Tokens.Layout.size(.sixteen))
            .background(.background, in: RoundedRectangle(cornerRadius: Tokens.Layout.radius(.sixteen)))
            .overlay {
                RoundedRectangle(cornerRadius: Tokens.Layout.radius(.sixteen))
                    .stroke(.quaternary, lineWidth: 1)
            }
        }
        .buttonStyle(.plain)
        .accessibilityLabel("\(model.title), \(selectedTitle)")
        .accessibilityHint("Double tap to choose a different \(model.title.lowercased())")
    }
}
