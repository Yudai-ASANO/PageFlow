//
//  ContentView.swift
//  PageFlowExample
//
//  Created by Yudai Kanaoka on 2026/01/06.
//

import SwiftUI
import PageFlow

struct ContentView: View {
    // PageFlowライブラリのPageを使用
    let pages: [Page] = [
        Page(id: 1),
        Page(id: 2),
        Page(id: 3)
    ]

    let navigationTitle: String = "PageFlow Example"
    
    var body: some View {
        NavigationStack {
            List(pages) { page in
                Text("Page \(page.id)")
            }
            .navigationTitle(navigationTitle)
        }
    }
}

#Preview {
    ContentView()
}
