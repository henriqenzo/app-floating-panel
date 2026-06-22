//
//  AppKitTestApp.swift
//  AppKitTest
//
//  Created by Enzo Henrique Botelho Romão on 10/06/26.
//

import SwiftUI

@main
struct AppKitTestApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) var appDelegate

    var body: some Scene { 
        Window("App", id: "main-window") {
            ContentView()
                .environmentObject(appDelegate.panelManager)
        }
        .windowResizability(.contentSize)
        
        Settings {
            EmptyView()
        }
    }
}

final class AppDelegate: NSObject, NSApplicationDelegate {

    let panelManager = PanelManager()
    private var statusItem: NSStatusItem!

    func applicationDidFinishLaunching(_ notification: Notification) {

        statusItem = NSStatusBar.system.statusItem(
            withLength: NSStatusItem.variableLength
        )

        if let button = statusItem.button {
            if let image = NSImage(named: "logo-e") {
                image.isTemplate = true
                image.size = NSSize(width: 16, height: 16)
                button.image = image
            }

            button.target = self
            button.action = #selector(togglePanel)
        }
    }
    
    func applicationShouldTerminateAfterLastWindowClosed(
        _ sender: NSApplication
    ) -> Bool {
        false
    }

    @objc
    private func togglePanel() {
        panelManager.togglePanel()
    }
}
