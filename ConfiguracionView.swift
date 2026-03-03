//
//  ConfiguracionView.swift
//  2026
//
//  Created by Jesus Wong on 16/02/26.
//
import SwiftUI
struct ConfiguracionView: View {
    /* private var ordenes = [
        "Alfabetico",
        "Subtitulo",
        "Fotos"
    ] */
    @State private var ordenSeleccionado = OrdenAMostrarType.titulo
    @State private var mostrarSoloConFoto = false
    @State private var precioMaximo = 5
    @Environment(\.presentationMode) var presentationMode
    @State private var mostrarAlerta = false
    @EnvironmentObject var settingsStore : SettingsStore
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("ORDEN PREFERENCIAS")){
                    Picker(selection: $ordenSeleccionado, label: Text("Orden a mostrar")) {
                        ForEach(OrdenAMostrarType.allCases, id: \.self) {
                            orderType in
                            Text(orderType.text)
                        }
                    }
                }
                Section(header: Text("FILTROS")){
                    Toggle(isOn: $mostrarSoloConFoto) {
                        Text("Mostrar solo con foto")
                    }
                    Stepper(onIncrement: {
                        self.precioMaximo += 1
                        if self.precioMaximo > 5 {
                            self.precioMaximo = 5
                        }
                    }, onDecrement: {
                        self.precioMaximo -= 1
                        if self.precioMaximo < 1 {
                            self.precioMaximo = 1
                        }
                    }) {
                        Text("Mostar \(String(repeating: "$", count: precioMaximo)) o menor")
                    }
                }
            }
            .toolbar(){
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button (action: {
                        presentationMode.wrappedValue.dismiss()
                    },
                            label: {
                            Text("Guardar")
                            //.font(.title)
                            .foregroundColor(.black)
                    })
                }
                ToolbarItem(placement: .navigationBarLeading) {
                    Button (action: {
                        presentationMode.wrappedValue.dismiss()
                    },
                            label: {
                            Text("Cancelar")
                            //.font(.title)
                            .foregroundColor(.black)
                    })
                }
            }

            .alert(isPresented: $mostrarAlerta) {
                Alert(title: Text("Ojo"),
                      message: Text("Estas seguuro que deseas guardar los cambios??"),
                      primaryButton: .default(Text("Si"),
                      action: {
                    self.settingsStore.orden = self.ordenSeleccionado
                    self.settingsStore.mostrarSoloImagen = self.mostrarSoloConFoto
                    self.settingsStore.precioMaximo = self.precioMaximo
                    self.presentationMode.wrappedValue.dismiss()}),
                      secondaryButton: .cancel(Text("No"))
                )
            }
            .onAppear {
                self.ordenSeleccionado = self.settingsStore.orden
                self.mostrarSoloConFoto = self.settingsStore.mostrarSoloImagen
                self.precioMaximo = self.precioMaximo
            }
        }
    }
}
struct ConfiguracionView_Previews: PreviewProvider {
    static var previews: some View {
        ConfiguracionView()
            .environmentObject(SettingsStore())
    }
}
