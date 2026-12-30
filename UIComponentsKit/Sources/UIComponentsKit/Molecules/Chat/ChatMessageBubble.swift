//
//  ChatMessageBubble.swift
//  UIComponentsKit
//
//  Created by belal medhat.
//

import SwiftUI
public enum MessageSender: Sendable {
    case user
    case assistant
}
public struct ChatMessageBubble: View {

    // MARK: - Properties

    private let text: String
    private let photo: Image?
    private let role: MessageSender

    // MARK: - Initialization

    public init(
        text: String,
        photo: Image? = nil,
        role: MessageSender
    ) {
        self.text = text
        self.photo = photo
        self.role = role
    }

    // MARK: - Body

    public var body: some View {

        switch role {
        case .user:
            UserMessageBubble(text: text, photo: photo)
        case .assistant:
            AssistantMessageBubble(text: text)
        }
    }
}

public struct UserMessageBubble: View {

    // MARK: - Properties

    private let text: String
    private let photo: Image?

    // MARK: - Initialization

    public init(
        text: String,
        photo: Image? = nil
    ) {
        self.text = text
        self.photo = photo
    }

    // MARK: - Body

    public var body: some View {

        VStack(alignment: .leading, spacing: 8) {

            if let photo {
                photo
                    .resizable()
                    .scaledToFit()
                    .frame(maxHeight: 170)
                    .clipShape(.rect(cornerRadius: 12))
            }

            Text(text)
                .foregroundStyle(Tokens.Colors.Texts.primary)
                .textSelection(.enabled)
        }
        .padding(12)
        .background(
            Tokens.Colors.Backgrounds.extraLightGreen,
            in: .rect(cornerRadius: 16)
        )
        .padding(.leading, 32)
        .frame(maxWidth: .infinity, alignment: .trailing)
    }
}

import SwiftUI

public struct AssistantMessageBubble: View {

    // MARK: - Properties

    private let text: String

    // MARK: - Initialization

    public init(text: String) {
        self.text = text
    }

    // MARK: - Body

    public var body: some View {

        AIMarkdownText(content: text)
            .padding(12)
            .background(
                Color.secondary.opacity(0.08),
                in: .rect(cornerRadius: 16)
            )
            .padding(.trailing, 32)
            .frame(
                maxWidth: .infinity,
                alignment: .leading
            )
    }
}

// MARK: - Markdown Block
enum MarkdownBlock {

    case heading(level: Int, text: String)
    case paragraph(String)
    case bullet(String)
    case numbered(number: Int, text: String)
    case divider
    case table(MarkdownTable)
}
struct MarkdownTable {

    let headers: [String]
    let rows: [[String]]
}

// MARK: - Markdown Parser

struct MarkdownParser {

    // MARK: - Parsing

    func parse(_ content: String) -> [MarkdownBlock] {

        let lines = content
            .components(separatedBy: .newlines)

        var blocks: [MarkdownBlock] = []
        var index = 0

        while index < lines.count {

            if let table = parseTable(
                lines,
                index: &index
            ) {
                blocks.append(.table(table))
                continue
            }

            if let block = parseLine(lines[index]) {
                blocks.append(block)
            }

            index += 1
        }

        return blocks
    }
}

// MARK: - Table Parsing

private extension MarkdownParser {

    func parseTable(
        _ lines: [String],
        index: inout Int
    ) -> MarkdownTable? {

        guard index + 1 < lines.count else {
            return nil
        }

        let headerLine = lines[index]
        let separatorLine = lines[index + 1]

        guard isTableRow(headerLine),
              isTableSeparator(separatorLine) else {
            return nil
        }

        let headers = parseTableRow(headerLine)
        let separators = parseTableRow(separatorLine)

        guard !headers.isEmpty,
              headers.count == separators.count else {
            return nil
        }

        var rows: [[String]] = []
        var nextIndex = index + 2

        while nextIndex < lines.count,
              isTableRow(lines[nextIndex]) {

            let row = parseTableRow(lines[nextIndex])

            guard row.count == headers.count else {
                break
            }

            rows.append(row)
            nextIndex += 1
        }

        index = nextIndex

        return MarkdownTable(
            headers: headers,
            rows: rows
        )
    }

    func isTableRow(_ line: String) -> Bool {

        let text = line.trimmingCharacters(in: .whitespaces)

        return text.contains("|")
            && parseTableRow(text).count > 1
    }

    func isTableSeparator(_ line: String) -> Bool {

        guard isTableRow(line) else {
            return false
        }

        let cells = parseTableRow(line)

        return !cells.isEmpty && cells.allSatisfy {

            $0.range(
                of: #"^:?-{3,}:?$"#,
                options: .regularExpression
            ) != nil
        }
    }

    func parseTableRow(_ line: String) -> [String] {

        var text = line.trimmingCharacters(in: .whitespaces)

        if text.hasPrefix("|") {
            text.removeFirst()
        }

        if text.hasSuffix("|") {
            text.removeLast()
        }

        return text
            .components(separatedBy: "|")
            .map {
                $0.trimmingCharacters(in: .whitespaces)
            }
    }
}

// MARK: - Standard Markdown Parsing

private extension MarkdownParser {

    func parseLine(_ line: String) -> MarkdownBlock? {

        let text = line.trimmingCharacters(in: .whitespaces)

        guard !text.isEmpty else {
            return nil
        }

        if ["---", "***", "___"].contains(text) {
            return .divider
        }

        let headingLevel = text.prefix { $0 == "#" }.count

        if (1...6).contains(headingLevel),
           text.dropFirst(headingLevel).first == " " {

            return .heading(
                level: headingLevel,
                text: String(
                    text.dropFirst(headingLevel + 1)
                )
            )
        }

        if text.hasPrefix("- ") ||
            text.hasPrefix("* ") ||
            text.hasPrefix("+ ") {

            return .bullet(
                String(text.dropFirst(2))
            )
        }

        if let range = text.range(
            of: #"^\d+\.\s+"#,
            options: .regularExpression
        ) {

            let number = Int(
                text[range].prefix { $0.isNumber }
            ) ?? 1

            return .numbered(
                number: number,
                text: String(text[range.upperBound...])
            )
        }

        return .paragraph(text)
    }
}
// MARK: - AI Markdown Text

public struct AIMarkdownText: View {

    // MARK: - Properties

    private let blocks: [MarkdownBlock]

    // MARK: - Initialization

    public init(content: String) {
        self.blocks = MarkdownParser().parse(content)
    }

    // MARK: - Body

    public var body: some View {

        VStack(alignment: .leading, spacing: 12) {

            ForEach(
                Array(blocks.enumerated()),
                id: \.offset
            ) { _, block in

                blockView(block)
            }
        }
        .frame(
            maxWidth: .infinity,
            alignment: .leading
        )
        .textSelection(.enabled)
    }
}

// MARK: - Block Rendering

private extension AIMarkdownText {

    @ViewBuilder
    func blockView(_ block: MarkdownBlock) -> some View {

        switch block {

        case .heading(let level, let text):

            headingView(
                level: level,
                text: text
            )

        case .paragraph(let text):

            paragraphView(text)

        case .bullet(let text):

            listRow(
                marker: "•",
                text: text
            )

        case .numbered(let number, let text):

            listRow(
                marker: "\(number).",
                text: text
            )

        case .divider:

            Divider()
                .padding(.vertical, 4)
        case .table(let table):

            MarkdownTableView(table: table)
        }
    }

    func headingView(
        level: Int,
        text: String
    ) -> some View {

        markdownText(text)
            .font(headingFont(level))
            .fontWeight(.semibold)
            .foregroundStyle(.primary)
            .padding(.top, 8)
            .accessibilityAddTraits(.isHeader)
    }

    func paragraphView(_ text: String) -> some View {

        markdownText(text)
            .font(.body)
            .foregroundStyle(.primary)
            .lineSpacing(5)
            .fixedSize(
                horizontal: false,
                vertical: true
            )
    }

    func listRow(
        marker: String,
        text: String
    ) -> some View {

        HStack(
            alignment: .firstTextBaseline,
            spacing: 8
        ) {

            Text(marker)
                .foregroundStyle(.secondary)
                .accessibilityHidden(true)

            markdownText(text)
                .foregroundStyle(.primary)
                .lineSpacing(4)
                .frame(
                    maxWidth: .infinity,
                    alignment: .leading
                )
                .fixedSize(
                    horizontal: false,
                    vertical: true
                )
        }
        .font(.body)
        .padding(.leading, 8)
    }
}

// MARK: - Markdown Formatting

private extension AIMarkdownText {

    func markdownText(_ content: String) -> Text {

        let options = AttributedString.MarkdownParsingOptions(
            interpretedSyntax: .inlineOnlyPreservingWhitespace
        )

        let attributedContent = try? AttributedString(
            markdown: content,
            options: options
        )

        return Text(
            attributedContent ?? AttributedString(content)
        )
    }

    func headingFont(_ level: Int) -> Font {

        switch level {

        case 1:
            .largeTitle

        case 2:
            .title

        case 3:
            .title2

        case 4:
            .title3

        case 5:
            .headline

        default:
            .subheadline
        }
    }
}

struct MarkdownTableView: View {

    // MARK: - Properties

    let table: MarkdownTable

    @ScaledMetric(relativeTo: .subheadline)
    private var minimumColumnWidth: CGFloat = 100

    @ScaledMetric(relativeTo: .subheadline)
    private var maximumColumnWidth: CGFloat = 200

    private let cellPadding: CGFloat = 10
    private let cornerRadius: CGFloat = 8

    // MARK: - Body

    var body: some View {

        ScrollView(.horizontal) {

            VStack(alignment: .leading, spacing: 0) {

                headerRow

                ForEach(table.rows.indices, id: \.self) { index in

                    Divider()

                    dataRow(
                        table.rows[index],
                        index: index
                    )
                }
            }
            .fixedSize(horizontal: true, vertical: false)
            .background(Color.primary.opacity(0.02))
            .clipShape(
                .rect(cornerRadius: cornerRadius)
            )
            .overlay {
                RoundedRectangle(cornerRadius: cornerRadius)
                    .strokeBorder(
                        Color.primary.opacity(0.12),
                        lineWidth: 1
                    )
            }
        }
        .scrollIndicators(.visible)
        .defaultScrollAnchor(.leading)
    }
}

// MARK: - Table Rows

private extension MarkdownTableView {

    var headerRow: some View {

        tableRow(
            table.headers,
            isHeader: true
        )
        .background {
            Color.primary.opacity(0.08)
        }
    }

    func dataRow(
        _ row: [String],
        index: Int
    ) -> some View {

        tableRow(row)
            .background {
                index.isMultiple(of: 2)
                    ? Color.clear
                    : Color.primary.opacity(0.035)
            }
    }

    func tableRow(
        _ values: [String],
        isHeader: Bool = false
    ) -> some View {

        HStack(alignment: .top, spacing: 0) {

            ForEach(table.headers.indices, id: \.self) { index in

                tableCell(
                    values.indices.contains(index)
                        ? values[index]
                        : "",
                    column: index,
                    isHeader: isHeader
                )
            }
        }
    }
}

// MARK: - Table Cell

private extension MarkdownTableView {

    func tableCell(
        _ content: String,
        column: Int,
        isHeader: Bool
    ) -> some View {

        Text(markdownContent(content))
            .font(
                isHeader
                    ? .subheadline.weight(.semibold)
                    : .subheadline
            )
            .multilineTextAlignment(.leading)
            .lineLimit(nil)
            .fixedSize(horizontal: false, vertical: true)
            .frame(
                width: columnWidth(for: column),
                alignment: .topLeading
            )
            .padding(cellPadding)
    }
}

// MARK: - Column Sizing

private extension MarkdownTableView {

    func columnWidth(for index: Int) -> CGFloat {

        let header = table.headers[index]

        let values = table.rows.compactMap { row in
            row.indices.contains(index) ? row[index] : nil
        }

        let longestContent = ([header] + values)
            .map(\.count)
            .max() ?? 0

        let estimatedWidth = CGFloat(longestContent) * 7

        return min(
            max(estimatedWidth, minimumColumnWidth),
            maximumColumnWidth
        )
    }
}

// MARK: - Markdown Formatting

private extension MarkdownTableView {

    func markdownContent(
        _ content: String
    ) -> AttributedString {

        (try? AttributedString(
            markdown: content,
            options: .init(
                interpretedSyntax: .inlineOnlyPreservingWhitespace
            )
        )) ?? AttributedString(content)
    }
}

// MARK: - Preview

#Preview {

    ScrollView {

        AssistantMessageBubble(
            text: """
            Here is how you should adjust watering \
            throughout the year.

            ### Seasonal Adjustments

            | Season | Watering Needs |
            |--------|----------------|
            | **Spring/Summer** | Frequent watering |
            | **Fall/Winter** | Reduce watering |

            ---

            ### Plant Comparison

            | Plant | Water | Light |
            |-------|-------|-------|
            | Aloe Vera | Low | Full sun |
            | Monstera | Moderate | Indirect |
            | Sunflower | Moderate | Full sun |

            **Important:** Always check soil moisture \
            before watering.
            """
        )
        .padding()
    }
}

