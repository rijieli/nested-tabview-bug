//
//  TabViewBugApp.swift
//  TabViewBug
//
//  Created by Roger on 2025/11/12.
//

import SwiftUI

@main
struct TabViewBugApp: App {
    @State var selected: GalleryTab = .tab1
    @State var size: CGSize = .zero
    var body: some Scene {
        WindowGroup {
            NavigationStack {
                ZStack {
                    ScrollView {
                        TabView(selection: $selected) {
                            ForEach(GalleryTab.allCases, id: \.self) { tab in
                                ScrollView {
                                    LinearGradient(
                                        colors: [colors[tab]!] + colorPalette,
                                        startPoint: .top,
                                        endPoint: .bottom
                                    )
                                    .frame(maxWidth: .infinity)
                                    .frame(height: 2000)
                                }
                            }
                        }
                        .tabViewStyle(.page(indexDisplayMode: .never))
                        .frame(width: size.width, height: size.height)
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .onGeometryChange(
                    for: CGSize.self,
                    of: { $0.size },
                    action: { self.size = $0 }
                )
                .ignoresSafeArea()
            }
        }
    }

    let colors = Dictionary(
        uniqueKeysWithValues:
            GalleryTab.allCases.enumerated().map { index, tab in
                (tab, colorPalette[index % colorPalette.count])
            }
    )
}

let colorPalette: [Color] = [.red, .blue, .green, .pink, .yellow]

enum GalleryTab: String, CaseIterable {
    case tab1, tab2, tab3, tab4, tab5
}
