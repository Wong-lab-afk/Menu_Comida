//
//  OdenAMostrarEnum.swift
//  2026
//
//  Created by Jesus Wong on 17/02/26.
//

import Foundation
import Combine
enum OrdenAMostrarType : Int, CaseIterable {
    case titulo = 0
    case subtitulo = 1
    case imagen = 2
    init(type: Int) {
        switch type{
        case 0: self = .titulo
        case 1: self = .subtitulo
        case 2: self = .imagen
        default: self = .titulo
        }
    }
    var text: String {
        switch self {
        case .titulo: return "Por Titulo"
        case .subtitulo: return "Por Subtitulo"
        case .imagen: return "Por Imagen"
        }
    }
    func predicate() -> ((CardModel, CardModel) -> Bool) {
        switch self {
        case .titulo: return {$0.Titulo < $1.Titulo}
        case .subtitulo: return {$0.SubTitulo < $1.SubTitulo}
        case .imagen: return {$0.Imagen ?? "" < $1.Imagen ?? ""}
        }
    }
} 
