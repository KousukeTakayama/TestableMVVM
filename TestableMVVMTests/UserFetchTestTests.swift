//
//  UserFetchTestTests.swift
//  TestableMVVM
//
//  Created by Takayama Kousuke on 2026/01/14.
//

import Testing
@testable import TestableMVVM

struct UserFetchTestTests {
    @Test
    func fetchUser_Success() async throws {
        let mockUser = User.create(name: "test")
        let mockUserModel = MockUserModel(user: mockUser)
        let viewModel = ContentViewModel(userModel: mockUserModel)

        await viewModel.fetchUser()

        #expect(viewModel.name == "test")
    }

    @Test
    func fetchUser_Failure() async throws {
        let mockUserModel = MockUserModel(shouldFail: true)
        let viewModel = ContentViewModel(userModel: mockUserModel)

        await viewModel.fetchUser()

        #expect(viewModel.name == "")
        #expect(viewModel.isShowError == true)
        #expect(viewModel.errorMessage == "エラーが発生しました")
    }
}
