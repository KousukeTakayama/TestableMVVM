//
//  User.swift
//  TestableMVVM
//
//  Created by Takayama Kousuke on 2026/01/14.
//

import Foundation

struct User {
    let id: Int
    let name: String
}

extension User {
    static func create(id: Int = 1, name: String = "") -> Self {
        User(id: id, name: name)
    }
}
