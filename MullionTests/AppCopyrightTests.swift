//
//  AppCopyrightTests.swift
//  MullionTests
//

import Foundation
@testable import Mullion
import Testing

struct AppCopyrightTests {
    /// 年と名義が LICENSE の 1 行目と同じであること
    @Test
    func noticeMatchesLicense() {
        #expect(AppCopyright.notice == "© 2026 Takumi Muraishi. All rights reserved.")
    }

    /// 「このアプリについて」パネルの表示（Info.plist）が、メインウィンドウの表示とずれていないこと。
    /// テストはアプリをホストにして動くので、`Bundle.main` はアプリの bundle になる
    @Test
    func aboutPanelCopyrightMatchesNotice() {
        let value = Bundle.main.object(forInfoDictionaryKey: "NSHumanReadableCopyright") as? String
        #expect(value == AppCopyright.notice)
    }
}
