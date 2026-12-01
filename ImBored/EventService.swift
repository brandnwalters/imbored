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

        var queryItems = [
            URLQueryItem(name: "place", value: city),
            URLQueryItem(name: "limit", value: "10")
        ]

        if category != "All" {
            queryItems.append(
                URLQueryItem(
                    name: "category",
                    value: category.lowercased()
                )
            )
        }

        components.queryItems = queryItems

        guard let url = components.url else {
            throw URLError(.badURL)
        }

        let (data, response) = try await URLSession.shared.data(
            from: url
        )

        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw URLError(.badServerResponse)
        }

        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase

        return try decoder.decode(
            EventSearchResponse.self,
            from: data
        )
    }
}
