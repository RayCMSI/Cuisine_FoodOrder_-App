//
//  CuisineApp.swift
//  Cuisine
//
//  Created by Christian Ruiz Mendez on 4/24/25.
//

import SwiftUI
import Firebase

@main
struct CuisineApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    
    var body: some Scene {
        WindowGroup {
            let viewModel = AppViewModel()
            let categories = Categories()
            ContentView()
                .environmentObject(viewModel)
                .environmentObject(categories)
        }
    }
}

class AppDelegate: NSObject, UIApplicationDelegate {
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions:
                     [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {
        
        FirebaseApp.configure()
        
        return true
    }
}
