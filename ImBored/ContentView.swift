//
//  ContentView.swift
//  ImBored
//
//  Created by Brandon Walters on 12/1/26.
//

import SwiftUI

struct ContentView: View {
    @State private var city = "San Francisco"
    @State private var selectedCategory = "All"
    @State private var showingCityEditor = false
    @State private var events: [Event] = []
    @State private var isLoading = false
    @State private var errorMessage: String?
    @State private var showingResults = false

    private let categories = [
            "All",
            "Music",
            "Arts",
            "Market",
            "Sports"
        ]

        var body: some View {
            NavigationStack {
                VStack(spacing: 20) {
                    Spacer()

                    Button {
                        isLoading = true
                        errorMessage = nil

                        Task {
                            do {
                                let response = try await EventService.searchEvents(
                                    city: city,
                                    category: selectedCategory
                                )

                                events = response.results

                                if events.isEmpty {
                                    errorMessage = response.message ?? "No events found."
                                } else {
                                    showingResults = true
                                }
                            } catch {
                                errorMessage = error.localizedDescription
                            }

                            isLoading = false
                        }
                    } label: {
                        Text(isLoading ? "Searching..." : "I'm Bored.")
                            .font(.largeTitle.bold())
                            .padding(.horizontal, 40)
                            .padding(.vertical, 24)
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.orange)
                    .clipShape(Capsule())
                    .foregroundStyle(.white)
                    .disabled(isLoading)
                    .buttonStyle(.borderedProminent)
                    .tint(.orange)
                    .clipShape(Capsule())
                    .foregroundStyle(.white)

                    Spacer()

                    HStack {
                        Button {
                            showingCityEditor = true
                        } label: {
                            Label(city, systemImage: "mappin.and.ellipse")
                        }
                        .tint(.black)

                        Spacer()

                        Picker("Category", selection: $selectedCategory) {
                            ForEach(categories, id: \.self) { category in
                                Text(category)
                            }
                        }
                        .tint(.black)
                        .pickerStyle(.menu)
                        .fixedSize()
                    }
                }
                .padding(25)
                .navigationDestination(isPresented: $showingResults) {
                    EventResultsView(events: events)
                }
                .sheet(isPresented: $showingCityEditor) {
                    VStack(spacing: 20) {
                        Text("Change City")
                            .font(.title2.bold())

                        TextField("Enter a city", text: $city)
                            .textFieldStyle(.roundedBorder)
                            .autocorrectionDisabled()

                        Button("Done") {
                            city = city.trimmingCharacters(
                                in: .whitespacesAndNewlines
                            )
                            showingCityEditor = false
                        }
                        .tint(.black)
                        .buttonStyle(.borderedProminent)
                        .disabled(
                            city.trimmingCharacters(
                                in: .whitespacesAndNewlines
                            ).isEmpty
                        )
                    }
                    .padding(30)
                }
            }
        }
}

#Preview {
    ContentView()
}
