//
//  ListViewState.swift
//  GoKiwiAssignment
//
//  Created by Swejan Kothamasu on 05/12/26.
//


enum ListViewState<Item> {
    case idle
    case loading
    case loaded(LoadedContent)
    case failure(message: String)

    enum LoadedContent {
        case empty
        case items([Item])
    }
}
