//
//  UserModelProtocol.swift
//  TestableMVVM
//
//  Created by Takayama Kousuke on 2026/01/14.
//

import Foundation

protocol UserModelProtocol {
    func fetchUser() async throws -> User
}
