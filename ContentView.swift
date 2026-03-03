//
//  ContentView.swift
//  2026
//
//  Created by Jesus Wong on 10/02/26.
//

import SwiftUI

struct ContentView: View{
@State private var isPlaying=false
    @State private var rojo = 0
    @State private var verde = 0
    @State private var amarillo = 0
    var body: some View {
        VStack {
            Button(action: {
                self.isPlaying.toggle()
            }){
                Image(systemName: isPlaying ?
                    "stop.circle.fill" :
                    "play.circle.fill")
                    .font(.system(size: 150))
                    .foregroundColor(isPlaying ? .red: .green)
                    
            }
            Circle()
                .frame(width: 100, height: 100)
                .foregroundColor(.blue)
                .overlay(Text("\(rojo+verde+amarillo)")
                    .font(.system(size: 50,weight: .bold, design: .rounded))
                    .foregroundColor(.white))
            HStack{
                contadorview(counter: $rojo,
                             color: .red)
                contadorview(counter: $verde,
                             color: .green)
                contadorview(counter: $amarillo,
                             color: .yellow)
            }
        }
        .padding()
    }
}
struct contadorview : View {
    @Binding var counter : Int
    var color : Color
    var body: some View {
        Button(action: {
            self.counter+=1
        }){
            Circle()
                .frame(width: 100, height: 100)
                .foregroundColor(color)
                .overlay(Text("\(counter)"))
                .font(.system(size: 50, weight: .bold, design: .rounded))
                .foregroundColor(.white)
        }
        }
    }
#Preview {
    ContentView()
}
