//
//  EisenhowerMatrixView.swift
//  MindAnchor
//
//  Created by Meik Eisenbraun on 24.08.2026.
//

import SwiftUI
import SwiftData

/// 4-Quadranten-Matrixansicht zur kognitiven Priorisierung nach dem Eisenhower-Prinzip.
public struct EisenhowerMatrixView: View {
    @Environment(\.dismiss) private var dismiss
    @Query private var allMemos: [MemoItem]

    public init() {}

    private var doFirstItems: [MemoItem] {
        allMemos.filter { $0.priority.isUrgent && $0.priority.isImportant && !$0.isCompleted }
    }

    private var scheduleItems: [MemoItem] {
        allMemos.filter { !$0.priority.isUrgent && $0.priority.isImportant && !$0.isCompleted }
    }

    private var delegateItems: [MemoItem] {
        allMemos.filter { $0.priority.isUrgent && !$0.priority.isImportant && !$0.isCompleted }
    }

    private var eliminateItems: [MemoItem] {
        allMemos.filter { !$0.priority.isUrgent && !$0.priority.isImportant && !$0.isCompleted }
    }

    public var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    Text("Das Eisenhower-Prinzip unterteilt Aufgaben nach Dringlichkeit und Wichtigkeit, um das Arbeitsgedächtnis gezielt zu entlasten.")
                        .font(.footnote)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)

                    // Quadrant 1: Dringend & Wichtig
                    quadrantBox(
                        title: PriorityLevel.urgent.quadrant,
                        color: .red,
                        items: doFirstItems,
                        description: "Krisen, akute Deadlines, kritische Meilensteine"
                    )

                    // Quadrant 2: Nicht dringend & Wichtig
                    quadrantBox(
                        title: PriorityLevel.high.quadrant,
                        color: .blue,
                        items: scheduleItems,
                        description: "Strategie, Lernen, Weiterbildung, Prävention"
                    )

                    // Quadrant 3: Dringend & Nicht wichtig
                    quadrantBox(
                        title: PriorityLevel.medium.quadrant,
                        color: .orange,
                        items: delegateItems,
                        description: "Unterbrechungen, Routineaufgaben"
                    )

                    // Quadrant 4: Nicht dringend & Nicht wichtig
                    quadrantBox(
                        title: PriorityLevel.low.quadrant,
                        color: .gray,
                        items: eliminateItems,
                        description: "Zeitfresser, irrelevante Notizen"
                    )
                }
                .padding()
            }
            .navigationTitle("Eisenhower-Matrix")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Schließen") { dismiss() }
                }
            }
        }
    }

    private func quadrantBox(title: String, color: Color, items: [MemoItem], description: String) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Circle().fill(color).frame(width: 10, height: 10)
                Text(title)
                    .font(.subheadline)
                    .fontWeight(.bold)
                    .foregroundColor(color)
                Spacer()
                Text("\(items.count)")
                    .font(.caption)
                    .fontWeight(.semibold)
                    .padding(.horizontal, 6)
                    .padding(.vertical, 2)
                    .background(color.opacity(0.15))
                    .foregroundColor(color)
                    .clipShape(Capsule())
            }

            Text(description)
                .font(.caption2)
                .foregroundColor(.secondary)

            if items.isEmpty {
                Text("Keine offenen Aufgaben in diesem Quadranten.")
                    .font(.caption)
                    .italic()
                    .foregroundColor(.secondary)
                    .padding(.vertical, 4)
            } else {
                ForEach(items.prefix(4)) { item in
                    NavigationLink(destination: MemoDetailView(item: item)) {
                        HStack {
                            Image(systemName: "circle")
                                .font(.caption2)
                                .foregroundColor(.secondary)
                            Text(item.title)
                                .font(.caption)
                                .foregroundColor(.primary)
                                .lineLimit(1)
                            Spacer()
                            Image(systemName: "chevron.right")
                                .font(.caption2)
                                .foregroundColor(.secondary)
                        }
                        .padding(.vertical, 2)
                    }
                    .buttonStyle(.plain)
                }
                if items.count > 4 {
                    Text("+ \(items.count - 4) weitere Aufgaben")
                        .font(.caption2)
                        .foregroundColor(.secondary)
                }
            }
        }
        .padding()
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}
