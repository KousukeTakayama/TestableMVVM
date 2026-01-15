//
//  Untitled.swift
//  TestableMVVM
//
//  Created by Takayama Kousuke on 2026/01/14.
//

import Foundation

class ContentViewModel: ObservableObject {
    @Published var name: String = ""
    @Published var errorMessage: String = ""
    @Published var isShowError: Bool = false

    private let userModel: UserModelProtocol

    init(userModel: UserModelProtocol) {
        self.userModel = userModel
    }

    @MainActor
    func fetchUser() async {
        do {
            let user = try await userModel.fetchUser()
            self.name = user.name
        } catch {
            self.errorMessage = "エラーが発生"
            isShowError = true
        }
    }
}
