//
//  LicensePlateContainerView.swift
//  All 50 Plates
//
//  Created by Jim Dabrowski on 9/4/21.
//

import SwiftUI

struct LicensePlateContainerView: View {
    // Watches the model for changes to the list
    @EnvironmentObject var model: AppModel

    var body: some View {
        NavigationStack {
            ViewBackground(color: .appBackground) {
                VStack(spacing: 0) {
                    GameProgressView().frame(maxWidth: .infinity, maxHeight: 72.0)
                    if model.displayedPlates.count == 0 {
                        EmptyListView(filterState: model.filterState).frame(maxHeight: .infinity)
                    } else {
                        PlateGridView()
                    }
                    FilterSelectorView()
                        .frame(maxWidth: .infinity, maxHeight: 72.0)
                }
                .sheet(isPresented: $model.aboutIsShowing) {
                    AboutView()
                }
            }
            .navigationTitle("All 50 Plates")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(Color.appDark, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    HStack(spacing: 4) {
                        Text("All").foregroundStyle(Color.appLight)
                        Text("50").foregroundStyle(Color("AccentColor"))
                        Text("Plates").foregroundStyle(Color.appLight)
                    }
                    .font(Font.appLargeTitle)
                    .textCase(.uppercase)
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        model.aboutIsShowing = true
                    } label: {
                        Label("About", systemImage: "gear").labelStyle(.iconOnly)
                    }
                }
            }
        }
    }
}

struct MyButtonStyle: ButtonStyle
{
    func makeBody(configuration: Configuration) -> some View
    {
        return configuration.label
            .scaleEffect(configuration.isPressed ? 0.9 : 1.0)
            .animation(.easeOut(duration: 0.2), value: configuration.isPressed)
    }
}


struct EmptyListView: View {
    let filterState: ListFilterState
    var body: some View {
        ZStack {
            VStack(spacing: 0) {
                Spacer()
                Image(systemName: filterState.emptyImage)
                    .resizable()
                    .frame(width: 64, height: 64)
                    .foregroundColor(.appSubtext)
                    .padding(.bottom, 16)
                Text(filterState.emptyTitle)
                    .foregroundColor(.appSubtext)
                    .font(.appWarningTitle)
                    .multilineTextAlignment(.center)
                    .padding(.bottom, 3)
                Text(filterState.emptyMessage)
                    .foregroundColor(.appSubtext)
                    .font(.appWarningMessage)
                    .multilineTextAlignment(.center)
                Spacer()
            }
            .padding()
        }
    }
}

struct LicensePlateContainerView_Previews: PreviewProvider {
    static var previews: some View {
        Group {
            LicensePlateContainerView()
                .environmentObject(AppModel(dataStore: MockDataStore()))
                .previewDisplayName("Grid View")
            EmptyListView(filterState: .found)
                .previewDisplayName("Empty Found View")
            EmptyListView(filterState: .notFound)
                .previewDisplayName("Empty Not Found View")
        }
    }
}

#if DEBUG
/// Every plate is found, with one date in each month, using the longest day numbers, so the
/// "Found:" line is as wide as it gets. Pick a narrow device or a split view to see truncation.
private struct LongDatesStore: LicensePlateStoreProtocol {
    func fetch() -> [LicensePlateModel] {
        let samples: [(String, String, String)] = [
            ("Alabama", "AL", "2026-01-28"), ("Alaska", "AK", "2026-02-28"),
            ("Arizona", "AZ", "2026-03-30"), ("Arkansas", "AR", "2026-04-30"),
            ("California", "CA", "2026-05-31"), ("Colorado", "CO", "2026-06-30"),
            ("Connecticut", "CT", "2026-07-31"), ("Delaware", "DE", "2026-08-31"),
            ("Florida", "FL", "2026-09-30"), ("Georgia", "GA", "2026-10-31"),
            ("Hawaii", "HI", "2026-11-30"), ("Idaho", "ID", "2026-12-31")
        ]
        return samples.map {
            LicensePlateModel(state: $0.0, plate: $0.1, found: true, date: "\($0.2)T12:00:00Z")
        }
    }
    func store(plates: [LicensePlateModel]) { }
    func reset() { }
}

#Preview("Long Dates") {
    let model = AppModel(dataStore: LongDatesStore())
    model.filterState = .found
    return LicensePlateContainerView()
        .environmentObject(model)
}
#endif
