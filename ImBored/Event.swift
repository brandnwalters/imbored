//
//  Event.swift
//  ImBored
//
//  Created by Brandon Walters on 12/1/26.
//

import Foundation

struct EventSearchResponse: Codable {
    let results: [Event]
    let message: String?
}

struct Event: Codable, Identifiable {
    let id: String
    let title: String
    let category: String
    let startsAt: String?
    let summary: String?
    let venue: EventVenue?
}

struct EventVenue: Codable {
    let name: String?
    let city: String?
}
