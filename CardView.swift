//
//  CardView.swift
//  2026
//
//  Created by Jesus Wong on 12/02/26.
//
import SwiftUI
struct CardView: View {
   var model: CardModel
   var body: some View {
       HStack {
           if let Imagen = model.Imagen {
               Image(Imagen)
                   .resizable()
                   .frame(width: 50, height: 50)
                   .cornerRadius(5)
                   .padding()
           } else {
               Image(systemName: "question")
                   .resizable()
                   .frame(width: 50, height: 50)
                   .cornerRadius(5)
                   .padding()
           }
           VStack(alignment: .leading) {
               Text(model.Titulo)
                   .font(.system(.title, design: .rounded))
                   .fontWeight(.black)
                   .multilineTextAlignment(.leading)
               Text(model.SubTitulo)
                   .font(.system(.subheadline, design: .rounded))
                   .fontWeight(.black)
                   .multilineTextAlignment(.leading)
               Text("\(String(repeating: "$", count: model.Precio)) ")
                   .fontWeight(.bold)
                   .foregroundColor(.yellow)
           }
           .frame(maxWidth: .infinity, alignment: .leading)
           .padding()
       }
   }
}

struct CardModel : Identifiable {
   var id = UUID()
   var Imagen : String?
   var Titulo : String
   var SubTitulo : String
   var Precio : Int = 1

}
struct CardView_Previews: PreviewProvider {
   static var previews: some View {
       CardView(model: CardModel(Imagen: "H", Titulo: "Burguer", SubTitulo: "El mas perron de aqui", Precio: 4))
   }
}
