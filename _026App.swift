//
//  _026App.swift
//  2026
//
//  Created by Jesus Wong on 10/02/26.
//

import SwiftUI



@main

struct _026App: App {
   var settingsStore = SettingsStore()
   var body: some Scene {
       WindowGroup {
           ListView()
               .environmentObject(settingsStore)

       }

   }

}
