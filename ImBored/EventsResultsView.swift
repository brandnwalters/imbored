//
//  EventsResultsView.swift
//  ImBored
//
//  Created by Brandon Walters on 12/1/26.
//

import SwiftUI

struct EventResultsView: View {
    let events: [Event]

    var body: some View {
        List {
            ForEach(events) { event in
                EventRow(event: event)
            }
        }
        .listStyle(.plain)
    }
}

struct EventRow: View {
    let event: Event

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(event.title)
                .font(.headline)

            HStack {
                Text(event.category.capitalized)

                if let city = event.venue?.city {
                    Text("·")
                    Text(city)
                }
            }
            .font(.subheadline)
            .foregroundStyle(.secondary)

            if let venueName = event.venue?.name {
                Text(venueName)
                    .font(.subheadline)
            }

            if let summary = event.summary {
                Text(summary)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineSpacing(3)
            }
        }
        .padding(.vertical, 16)
    }
}
