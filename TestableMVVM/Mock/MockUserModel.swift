//
//  MockUserModel.swift
//  TestableMVVM
//
//  Created by Takayama Kousuke on 2026/01/14.
//
//  MockUserModel.swift
//  TestableMVVM
//
//  Created by Takayama Kousuke on 2026/01/14.
//
import Foundation

class MockUserModel: UserModelProtocol {
    private let user: User
    private let shouldFail: Bool
    private let error: Error = NSError(domain: "TestError", code: 1)

    init(user: User = User.create(), shouldFail: Bool = false) {
        self.user = user
        self.shouldFail = shouldFail
    }

    func fetchUser() async throws -> User {
        if shouldFail {
            throw error
        }
        return user
    }
}
