//
//  StateView.swift
//  All 50 Plates
//
//  Created by Jim Dabrowski on 9/5/21.
//

import SwiftUI

struct LicensePlateView: View {
    @EnvironmentObject var model: AppModel

    // The license plate info to display
    let plateModel: LicensePlateModel

    var body: some View {
        VStack(spacing: 6) {
            ZStack(alignment: .topTrailing) {
                Image(plateModel.plate)
                    .resizable()
                    .scaledToFit()
                    .frame(maxWidth: .infinity)
                    .cornerRadius(6.0)
                    .opacity(plateModel.found ? 0.5 : 1.0)
                if plateModel.found {
                    Image(systemName: "checkmark.seal.fill")
                        .resizable()
                        .symbolRenderingMode(.palette)
                        .foregroundStyle(.white, Color("AccentColor"))
                        .frame(width: 40, height: 40)
                        .padding(6)
                }
            }
            .padding(.horizontal, 8)
            .padding(.top, 8)
            Text(plateModel.found ? "Found: \(plateModel.dateDisplay)" : "Not found")
                .font(.caption)
                .foregroundColor(Color.appSubtext)
                .lineLimit(1)
                .minimumScaleFactor(0.8)
                .padding(.horizontal, 8)
                .padding(.bottom, 8)
        }
        .background(Color.appCardBackground)
        .clipShape(RoundedRectangle(cornerRadius: 16.0))
        .overlay(
            RoundedRectangle(cornerRadius: 16.0)
                .stroke(lineWidth: 3.0)
                .foregroundColor(plateModel.found ? Color.accentColor : .appSubtext)
        )
    }

    func foundDateString(_ date: Date?) -> String {
        date?.formatted(date: .long, time: .omitted) ?? ""
    }
}

private let previewAppModel = AppModel(dataStore: MockDataStore())
private let previewPlates = MockDataStore().fetch()

#Preview("Grid Card") {
    LazyVGrid(columns: [GridItem(.adaptive(minimum: 150, maximum: 220))], spacing: 16) {
        ForEach(previewPlates) { plate in
            LicensePlateView(plateModel: plate)
        }
    }
    .padding()
    .environmentObject(previewAppModel)
}
