# LOK v2.1 Beta v1

此資料夾是可自行產生 Xcode 專案的 SwiftUI 原始碼包，最低部署版本 iOS 16.0。它不是已簽署 IPA，也不包含憑證、Provisioning Profile 或 Firebase 私密 plist。

## 專案
- `LOK/`：家庭成員 App，Bundle ID `app.pig365.LOK`
- `LOKAdmin/`：管理員 App，Bundle ID `app.pig365.LOKadmin`
- `Shared/`：共用 Firebase 與資料模型
- `project.yml`：XcodeGen 專案描述

## Firebase
兩個 App 沿用既有 Firebase 專案 `app-pig365-lokapp` 與既有 Realtime Database，不建立新專案、不要求更換資料庫。請將原本對應 App 的 `GoogleService-Info.plist` 分別放在 `LOK/GoogleService-Info.plist` 與 `LOKAdmin/GoogleService-Info.plist`。本 ZIP 不含該私密設定檔。

兩個版本都連到同一 Firebase 專案與同一 Realtime Database。`Shared/CloudService.swift` 已加入 Firebase Authentication 登入、討論即時監聽/新增、訊息即時監聽/傳送，以及以 RTDB transaction 更新點數餘額與流水。這些是實際 Firebase SDK 呼叫，不是本機假資料。Beta 的 21 項其餘系統功能仍有部分屬於功能規劃/入口，不能視為全部完成。

**啟用前必要條件：** 將原本兩個 App 各自的 `GoogleService-Info.plist` 放入指定位置；在既有 Firebase Authentication 中使用已建立的雙人帳號；並先核對既有 Realtime Database Rules。此包不會自行開放公開讀寫，也不會替你覆寫現有 Rules。點數交易雖在 RTDB 同一節點以 transaction 更新餘額及流水，仍必須由 Rules 限制管理員與可操作的對象。

## 產生 Xcode 專案
在有 Xcode 與 XcodeGen 的 macOS 環境執行：
```sh
xcodegen generate
open LOK_Beta_v1.xcodeproj
```

## CodeMagic
可沿用既有 CodeMagic workflow；需在 workflow 指定正確 scheme（`LOK` 或 `LOKAdmin`）及簽署設定。ZIP 不含 Apple 憑證與描述檔。

## 功能範圍
- 1. **動態島秘密訊號**：以 Live Activities / ActivityKit 顯示雙人狀態訊號；需使用者啟用。
- 2. **互動桌面控制台**：以 WidgetKit 顯示常用狀態與快捷入口。
- 3. **StandBy 家庭資訊站**：支援 StandBy 情境的家庭資訊小工具。
- 4. **Siri 魔法指令**：以 App Intents 提供 Siri 與捷徑操作。
- 5. **雙機同步模式**：透過既有 Firebase Realtime Database 同步雙人資料。
- 6. **雙人倒數事件**：共同建立倒數與重要日期。
- 7. **時間膠囊**：保存訊息與回憶，在指定日期回顧。
- 8. **聲音視覺實驗室**：以音訊輸入呈現視覺化效果，需明確授權麥克風。
- 9. **Liquid Glass 實驗室**：展示系統支援時可用的材質與介面效果。
- 10. **Metal 粒子引擎**：提供 Metal 圖形效果實驗入口。
- 11. **觸覺訊號編碼**：以 Core Haptics / UIKit 觸覺回饋傳遞訊號。
- 12. **本機 AI 助理**：提供本機助理入口；能力依裝置與系統 API 可用性調整。
- 13. **Spotlight 搜尋**：以 Core Spotlight 索引可搜尋的 App 內容。
- 14. **App Intents 快捷操作**：將支援操作提供給捷徑與系統。
- 15. **SharePlay**：以 GroupActivities 提供雙人同步活動入口。
- 16. **動態通知中心**：彙整 App 內提醒與未讀狀態。
- 17. **離線智慧快取**：暫存可離線讀取的內容，恢復連線後同步。
- 18. **互動式 PDF**：提供 PDF 檢視與互動入口。
- 19. **討論區**：主題、文字、回覆、多層串、編輯刪除、時間、即時同步與公告連結。
- 20. **即時訊息**：雙人一對一文字訊息、已讀未讀、時間、編輯刪除、通知、離線快取同步。
- 21. **雙人計點系統**：雙方餘額與流水紀錄；管理端加扣分、規則管理與撤銷，需交易一致性保護。

## 重要限制
- 本包是重建的原始碼基礎，不代表已在 Xcode / CodeMagic 完整編譯、簽署或實機驗證。
- ActivityKit、WidgetKit、App Intents、SharePlay、Core Haptics、Metal、Spotlight 等功能需要各自的 Extension、Entitlements、裝置能力或額外整合；此版本提供功能入口與設計骨架，不宣稱所有系統整合已完成。
- CloudService 提供實際雲端資料層 API；現有畫面尚未全部接上完整登入、錯誤處理與管理流程，不能宣稱整套產品已完成。
- 本 ZIP 未包含帳號密碼、Firebase plist、憑證或 Provisioning Profile。
