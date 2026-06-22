//
//  PanelContentView.swift
//  AppKitTest
//
//  Created by Enzo Henrique Botelho Romão on 17/06/26.
//

import SwiftUI

struct PanelContentView: View {
    @EnvironmentObject var panelManager: PanelManager
    
    var body: some View {
        VStack(spacing: 30) {
            Text("Painel Flutuante")

            Button("Fechar painel") {
                panelManager.closePanel()
            }
            
            Button("Abrir aplicativo") {
                NSApp.activate(ignoringOtherApps: true)
                
                if let mainWindow = NSApp.windows.first(where: { $0.identifier?.rawValue == "main-window" }) {
                    mainWindow.makeKeyAndOrderFront(nil)
                } else {
                    if let firstNormalWindow = NSApp.windows.first(where: { !$0.isKind(of: NSPanel.self) }) {
                        firstNormalWindow.makeKeyAndOrderFront(nil)
                    }
                }
                
                panelManager.closePanel()
            }
            .buttonStyle(.borderedProminent)
        }
        .frame(width: 400, height: 300)
        .background(.ultraThinMaterial)
        .cornerRadius(16)
    }
}

#Preview {
    PanelContentView()
}
