//
//  EventsResultsView.swift
//  ImBored
//
//  Created by Brandon Walters on 12/1/26.
//

import SwiftUI

import SwiftUI

struct EventResultsView: View {
    let events: [Event]

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                ForEach(events) { event in
                    EventCard(event: event)
                }
            }
            .padding(20)
        }
        .background(Color.gray.opacity(0.1))
    }
}

struct EventCard: View {
    let event: Event

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text(event.title)
                .font(.title3)
                .bold()

            Text(event.category.capitalized)
                .font(.caption)
                .foregroundStyle(.orange)

            if let venueName = event.venue?.name {
                Label(venueName, systemImage: "mappin.and.ellipse")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            if let summary = event.summary {
                Text(summary)
                    .foregroundStyle(.secondary)
                    .lineSpacing(4)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(20)
        .background(.background)
        .cornerRadius(16)
    }
}
