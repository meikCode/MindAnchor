//
//  StatisticsChartView.swift
//  MindAnchor
//
//  Created by Meik Eisenbraun on 25.08.2026.
//

import SwiftUI
import Charts
import SwiftData

/// Interaktives Statistik- und Auswertungs-Dashboard mit Swift Charts.
public struct StatisticsChartView: View {
    @Environment(\.dismiss) private var dismiss
    @Query private var allMemos: [MemoItem]
    @Query(sort: \CategoryTag.name) private var categories: [CategoryTag]

    public init() {}

    private var completedCount: Int {
        allMemos.filter { $0.isCompleted }.count
    }

    private var openCount: Int {
        allMemos.filter { !$0.isCompleted }.count
    }

    private var overdueCount: Int {
        allMemos.filter { $0.isOverdue }.count
    }

    private var completionRate: Double {
        guard !allMemos.isEmpty else { return 0.0 }
        return Double(completedCount) / Double(allMemos.count)
    }

    public var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 12) {
                    // KPI-Karten
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 10) {
                        kpiCard(title: "Gesamt", value: "\(allMemos.count)", subtitle: "Einträge", color: .blue)
                        kpiCard(title: "Erledigt", value: "\(Int(completionRate * 100))%", subtitle: "\(completedCount) von \(allMemos.count)", color: .green)
                        kpiCard(title: "Offen", value: "\(openCount)", subtitle: "Aktiv", color: .orange)
                        kpiCard(title: "Überfällig", value: "\(overdueCount)", subtitle: "Kritisch", color: overdueCount > 0 ? .red : .secondary)
                    }
                    .padding(.horizontal)

                    // Chart 1: Verteilung nach Prioritäten
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Offene Aufgaben nach Priorität")
                            .font(.subheadline.weight(.semibold))

                        Chart {
                            ForEach(PriorityLevel.allCases) { prio in
                                let count = allMemos.filter { $0.priority == prio && !$0.isCompleted }.count
                                BarMark(
                                    x: .value("Priorität", prio.title),
                                    y: .value("Anzahl", count)
                                )
                                .foregroundStyle(prio.color)
                                .annotation(position: .top) {
                                    if count > 0 {
                                        Text("\(count)")
                                            .font(.caption2)
                                            .foregroundColor(.secondary)
                                    }
                                }
                            }
                        }
                        .frame(height: 140)
                    }
                    .padding(12)
                    .background(Color(.secondarySystemBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .padding(.horizontal)

                    // Chart 2: Kategorie-Aufteilung
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Verteilung nach Kategorien")
                            .font(.subheadline.weight(.semibold))

                        if categories.isEmpty || allMemos.isEmpty {
                            Text("Keine ausreichenden Kategoriedaten vorhanden.")
                                .font(.caption)
                                .foregroundColor(.secondary)
                                .frame(height: 100)
                        } else {
                            Chart {
                                ForEach(categories) { cat in
                                    let catCount = allMemos.filter { $0.category?.id == cat.id }.count
                                    if catCount > 0 {
                                        SectorMark(
                                            angle: .value("Anzahl", catCount),
                                            innerRadius: .ratio(0.55),
                                            angularInset: 1.5
                                        )
                                        .foregroundStyle(cat.color)
                                        .cornerRadius(4)
                                    }
                                }
                            }
                            .frame(height: 135)

                            let activeCategories = categories.compactMap { cat -> (CategoryTag, Int)? in
                                let count = allMemos.filter { $0.category?.id == cat.id }.count
                                return count > 0 ? (cat, count) : nil
                            }
                            if !activeCategories.isEmpty {
                                LazyVGrid(
                                    columns: [GridItem(.flexible()), GridItem(.flexible())],
                                    alignment: .leading,
                                    spacing: 6
                                ) {
                                    ForEach(activeCategories, id: \.0.id) { cat, count in
                                        HStack(spacing: 6) {
                                            Circle()
                                                .fill(cat.color)
                                                .frame(width: 8, height: 8)
                                            Text(cat.name)
                                                .font(.caption)
                                                .foregroundColor(.primary)
                                                .lineLimit(1)
                                            Spacer(minLength: 4)
                                            Text("\(count)")
                                                .font(.caption.weight(.semibold))
                                                .foregroundColor(.secondary)
                                        }
                                    }
                                }
                                .padding(.top, 4)
                            }
                        }
                    }
                    .padding(12)
                    .background(Color(.secondarySystemBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .padding(.horizontal)
                }
                .padding(.vertical, 8)
            }
            .navigationTitle("Statistik & Übersicht")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Fertig") { dismiss() }
                }
            }
        }
    }

    private func kpiCard(title: String, value: String, subtitle: String, color: Color) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)
            Text(value)
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(color)
            Text(subtitle)
                .font(.caption2)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(12)
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}
