//
//  PriorityLevel.swift
//  MindAnchor
//
//  Created by Meik Eisenbraun on 17.08.2026.
//

import SwiftUI

/// Repräsentiert die Prioritätsstufen nach dem Eisenhower-Prinzip.
public enum PriorityLevel: Int, Codable, CaseIterable, Comparable, Sendable, Identifiable {
    case low = 1
    case medium = 2
    case high = 3
    case urgent = 4

    public var id: Int { rawValue }

    public var title: String {
        switch self {
        case .low: return "Niedrig"
        case .medium: return "Mittel"
        case .high: return "Hoch"
        case .urgent: return "Dringend"
        }
    }

    public var shortLabel: String {
        switch self {
        case .low: return "P4"
        case .medium: return "P3"
        case .high: return "P2"
        case .urgent: return "P1"
        }
    }

    public var color: Color {
        switch self {
        case .low: return .blue
        case .medium: return .green
        case .high: return .orange
        case .urgent: return .red
        }
    }

    public var iconName: String {
        switch self {
        case .low: return "arrow.down"
        case .medium: return "minus"
        case .high: return "arrow.up"
        case .urgent: return "exclamationmark.2"
        }
    }

    public var isUrgent: Bool {
        self == .urgent || self == .medium
    }

    public var isImportant: Bool {
        self == .urgent || self == .high
    }

    /// Eisenhower-Quadrant als lesbare Beschriftung für EisenhowerMatrixView.
    public var quadrant: String {
        switch (isUrgent, isImportant) {
        case (true,  true):  return "Q1: Sofort erledigen (Dringend & Wichtig)"
        case (false, true):  return "Q2: Terminieren & Planen (Wichtig, nicht dringend)"
        case (true,  false): return "Q3: Delegieren / Automatisieren"
        case (false, false): return "Q4: Eliminieren (Weder dringend noch wichtig)"
        }
    }

    public static func < (lhs: PriorityLevel, rhs: PriorityLevel) -> Bool {
        lhs.rawValue < rhs.rawValue
    }
}
