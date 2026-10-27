//
//  PlateGridView.swift
//  All 50 Plates
//
//  Created by Jim Dabrowski on 10/27/26.
//

import SwiftUI

/// Displays every plate in model.displayedPlates as an adaptive grid of LicensePlateView cards.
/// Column count is left entirely to SwiftUI: the grid just supplies a min/max card width.
struct PlateGridView: View {
    @EnvironmentObject var model: AppModel

    private var impact = UIImpactFeedbackGenerator(style: .light)

    private let columns = [GridItem(.adaptive(minimum: 150, maximum: 220), spacing: 16)]

    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 16) {
                ForEach(model.displayedPlates) { licensePlateModel in
                    Button {
                        impact.impactOccurred()
                        withAnimation {
                            model.tapped(plate: licensePlateModel)
                        }
                    } label: {
                        LicensePlateView(plateModel: licensePlateModel)
                    }
                    .buttonStyle(MyButtonStyle())
                }
            }
            .padding(16)
        }
        .scrollContentBackground(.hidden)
    }
}

struct PlateGridView_Previews: PreviewProvider {
    static var previews: some View {
        PlateGridView()
            .environmentObject(AppModel(dataStore: MockDataStore()))
    }
}
