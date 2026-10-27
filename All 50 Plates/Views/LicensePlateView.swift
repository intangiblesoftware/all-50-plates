//
//  StateView.swift
//  All 50 Plates
//
//  Created by Jim Dabrowski on 9/5/21.
//

import SwiftUI

struct LicensePlateView: View {
    enum Layout {
        case row
        case grid
    }

    @EnvironmentObject var model: AppModel

    // The license plate info to display
    let plateModel: LicensePlateModel
    var layout: Layout = .row

    var body: some View {
        switch layout {
        case .row:
            rowBody
        case .grid:
            gridBody
        }
    }

    // MARK: - Row layout (list)

    private var rowBody: some View {
        ViewBackground() {
            HStack {
                    Image(plateModel.plate)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 125)
                        .cornerRadius(6.0)
                        .opacity(plateModel.found ? 0.5 : 1.0)
                    Spacer()
                    Text(plateModel.dateDisplay)
                        .font(.appText)
                        .foregroundColor(Color.appSubtext)
                    Spacer()
                    Image(systemName: plateModel.found ? "checkmark.circle.fill" : "checkmark.circle")
                        .resizable()
                        .foregroundColor(plateModel.found ? Color("AccentColor") : Color.appSubtext)
                        .frame(width: 36, height: 36)
                }
                .padding([.horizontal])
                .padding([.vertical], 8.0)
                .background(Color.appCardBackground).clipShape(RoundedRectangle(cornerRadius: 16.0))
                .frame(maxWidth: .infinity)
                .overlay(
                    RoundedRectangle(cornerRadius: 16.0)
                        .stroke(lineWidth: 1.0)
                    .foregroundColor(plateModel.found ? Color.accentColor : .appSubtext))
        }
    }

    // MARK: - Grid layout (adaptive grid card)

    private var gridBody: some View {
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
                .padding(.bottom, 8)
        }
        .background(Color.appCardBackground)
        .clipShape(RoundedRectangle(cornerRadius: 16.0))
        .overlay(
            RoundedRectangle(cornerRadius: 16.0)
                .stroke(lineWidth: 1.0)
                .foregroundColor(plateModel.found ? Color.accentColor : .appSubtext)
        )
    }

    func foundDateString(_ date: Date?) -> String {
        date?.formatted(date: .long, time: .omitted) ?? ""
    }
}

private let previewAppModel = AppModel(dataStore: MockDataStore())
private let previewPlates = MockDataStore().fetch()

#Preview("Row") {
    VStack(spacing: 24.0) {
        ForEach(previewPlates.prefix(5)) { plate in
            LicensePlateView(plateModel: plate, layout: .row)
        }
    }
    .padding()
    .environmentObject(previewAppModel)
}

#Preview("Grid") {
    LazyVGrid(columns: [GridItem(.adaptive(minimum: 150))], spacing: 16) {
        ForEach(previewPlates.prefix(6)) { plate in
            LicensePlateView(plateModel: plate, layout: .grid)
        }
    }
    .padding()
    .environmentObject(previewAppModel)
}
