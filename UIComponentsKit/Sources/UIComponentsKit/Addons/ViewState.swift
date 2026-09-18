//
//  ViewState.swift
//  UIComponentsKit
//
//  Created by belal medhat on 20/08/2026.
//

public enum ViewState<T> {
    case idle
    case loading
    case loaded(T)
    case empty(ViewStateModel)
    case failed(ViewStateModel)
}
