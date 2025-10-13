import Foundation
import UIKit

struct CharactersResponse: Decodable {
    let results: [Characters]
}

struct Characters: Decodable {
    let id: Int
    let name: String
    let status: String
    let species: String
    let type: String
    let gender: String
    let origin: CharacterLocation
    let location: CharacterLocation
    let image: String
    let episode: [String]
    let url: String
    let created: String
}

struct CharacterLocation: Decodable {
    let name: String
    let url: String
}

struct CharacterCellData {
    let id: Int
    let name: String
    let status: String
    let imageURL: String
}
