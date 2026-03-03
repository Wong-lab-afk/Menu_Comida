//
//  DetallesView.swift
//  2026
//
//  Created by Jesus Wong on 12/02/26.
//
import SwiftUI

 

struct DetallesView: View {

    var model: CardModel

    var body: some View {

        VStack {

            if let imagen = model.Imagen {

                Image(imagen)

                    .resizable()

                    .aspectRatio(contentMode: .fit)

                 

                    .cornerRadius(5)

                    .padding()

            }

             

                Text(model.Titulo)

                    .font(.system(.title, design: .rounded))

                    .fontWeight(.black)

                    .multilineTextAlignment(.leading)

 

                Text(model.SubTitulo)

                    .font(.system(.subheadline, design: .rounded))

                    .fontWeight(.black)

                    .multilineTextAlignment(.leading)

 

        }

    }

}

 

struct DetallesView_Previews: PreviewProvider {

    static var previews: some View {

        DetallesView(model: CardModel(Imagen: "H", Titulo: "Hamburbur", SubTitulo: "Las mas perronas"))

    }

}
