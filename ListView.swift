//
//  ListView.swift
//  2026
//
//  Created by Jesus Wong on 12/02/26.
//

import SwiftUI

struct ListView: View {
    var lista = ["uno", "dos", "tres", "cuatro"]
    var cartas = [
        CardModel(Imagen: "H", Titulo: "La burguer", SubTitulo: "la mas monchosa", Precio: 1),
        CardModel(Imagen: "l1", Titulo: "Libros", SubTitulo: "Los mas interesantes", Precio: 2),
        CardModel(Imagen: "l2", Titulo: "Libros 2", SubTitulo: "todavia mas interesantes", Precio: 3),
        CardModel(Imagen: "P", Titulo: "Pizza Pizza", SubTitulo: "sel pequeno cesar no abandona", Precio: 4),
        CardModel(Imagen: "sh", Titulo: "El sushi", SubTitulo: "el mas monchoson", Precio: 5),
    ]
    @State private var mostrarConfig : Bool = false
    @EnvironmentObject var settingsStore : SettingsStore
    var body: some View {
        NavigationView {
            List {
                /*ForEach(1...50, id: \.self){
                 l in Text("item \(l)")
                 }
                 */
                ForEach(cartas.sorted(by: self.settingsStore.orden.predicate())){ c in
                    if self.debeMostrarItem(item: c) {
                        NavigationLink(destination: DetallesView(model: c)) {
                            CardView(model: c)
                        }
                    }
                }
            }
            .navigationTitle("Cartas \(self.settingsStore.precioMaximo)")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button (action: {
                        self.mostrarConfig = true
                    },
                            label: {
                            Image(systemName: "gear")
                            .font(.title)
                            .foregroundColor(.black)
                    })
                }
            }
            .sheet(isPresented: $mostrarConfig) {
                ConfiguracionView()
                    .environmentObject(self.settingsStore)
            }
        }
    }
    private func debeMostrarItem (item:CardModel)-> Bool {
        return (!self.settingsStore.mostrarSoloImagen ||
                !(item.Imagen?.isEmpty ??  true)) && item.Precio <=
                self.settingsStore.precioMaximo
    }
}

struct ListView_Previews: PreviewProvider {
    static var previews: some View {
        ListView()
            .environmentObject(SettingsStore())
    }
}
