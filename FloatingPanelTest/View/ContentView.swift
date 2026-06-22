//
//  ContentView.swift
//  AppKitTest
//
//  Created by Enzo Henrique Botelho Romão on 10/06/26.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var panelManager: PanelManager
    
    var body: some View {
        VStack(spacing: 30) {
            Text("Aplicativo")
            
            Button("Abrir painel") {
                panelManager.showPanel()
            }
        }
        .frame(width: 400, height: 300)
        .background(.gray)
    }
}

#Preview {
    ContentView()
}
