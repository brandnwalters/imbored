//
//  EventService.swift
//  ImBored
//
//  Created by Brandon Walters on 12/1/26.
//

import Foundation

class EventService {
    static func searchEvents(
        city: String,
        category: String
    ) async throws -> EventSearchResponse {
        var components = URLComponents(
            string: "https://api.thingstodoapi.com/v1/search"
        )!

        components.queryItems = [
            URLQueryItem(name: "place", value: city),
            URLQueryItem(name: "limit", value: "10")
        ]

        if category != "All" {
            components.queryItems?.append(
                URLQueryItem(
                    name: "category",
                    value: category.lowercased()
                )
            )
        }

        let url = components.url!
        let (data, _) = try await URLSession.shared.data(from: url)

        let decoder = JSONDecoder()
        return try decoder.decode(EventSearchResponse.self, from: data)
    }
}
