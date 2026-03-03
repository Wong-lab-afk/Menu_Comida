//
//  SettingStore.swift
//  2026
//
//  Created by Jesus Wong on 17/02/26.
//
import Foundation
import Combine


final class SettingsStore : ObservableObject {

     

    init(){

        UserDefaults.standard.register(defaults: [

            "view.preferences.mostrarSoloConImagen": false,

            "view.preferences.orden": 0,

            "view.preferences.precioMaximo": 5

        ])

    }

     

    @Published var mostrarSoloImagen: Bool = UserDefaults.standard.bool(forKey: "view.preferences.mostrarSoloConImagen") {

        didSet {

            UserDefaults.standard.set(mostrarSoloImagen, forKey: "view.preferences.mostrarSoloConImagen")

        }

    }

     

    @Published var orden: OrdenAMostrarType = OrdenAMostrarType (type:

    UserDefaults.standard.integer(forKey: "view.preferences.orden")) {

        didSet {

            UserDefaults.standard.set(orden.rawValue, forKey: "view.preferences.orden")

        }

    }

     

    @Published var precioMaximo: Int = UserDefaults.standard.integer(forKey: "view.preferences.precioMaximo") {

        didSet {

            UserDefaults.standard.set(precioMaximo, forKey: "view.preferences.precioMaximo")

        }

    }

}
