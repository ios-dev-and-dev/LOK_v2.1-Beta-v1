import SwiftUI

struct BetaFeature: Identifiable { let id: Int; let title: String; let detail: String }
struct BetaFeaturesView: View {
    private let items: [BetaFeature] = [
        BetaFeature(id: 1, title: "動態島秘密訊號", detail: "以 Live Activities / ActivityKit 顯示雙人狀態訊號；需使用者啟用。"),
        BetaFeature(id: 2, title: "互動桌面控制台", detail: "以 WidgetKit 顯示常用狀態與快捷入口。"),
        BetaFeature(id: 3, title: "StandBy 家庭資訊站", detail: "支援 StandBy 情境的家庭資訊小工具。"),
        BetaFeature(id: 4, title: "Siri 魔法指令", detail: "以 App Intents 提供 Siri 與捷徑操作。"),
        BetaFeature(id: 5, title: "雙機同步模式", detail: "透過既有 Firebase Realtime Database 同步雙人資料。"),
        BetaFeature(id: 6, title: "雙人倒數事件", detail: "共同建立倒數與重要日期。"),
        BetaFeature(id: 7, title: "時間膠囊", detail: "保存訊息與回憶，在指定日期回顧。"),
        BetaFeature(id: 8, title: "聲音視覺實驗室", detail: "以音訊輸入呈現視覺化效果，需明確授權麥克風。"),
        BetaFeature(id: 9, title: "Liquid Glass 實驗室", detail: "展示系統支援時可用的材質與介面效果。"),
        BetaFeature(id: 10, title: "Metal 粒子引擎", detail: "提供 Metal 圖形效果實驗入口。"),
        BetaFeature(id: 11, title: "觸覺訊號編碼", detail: "以 Core Haptics / UIKit 觸覺回饋傳遞訊號。"),
        BetaFeature(id: 12, title: "本機 AI 助理", detail: "提供本機助理入口；能力依裝置與系統 API 可用性調整。"),
        BetaFeature(id: 13, title: "Spotlight 搜尋", detail: "以 Core Spotlight 索引可搜尋的 App 內容。"),
        BetaFeature(id: 14, title: "App Intents 快捷操作", detail: "將支援操作提供給捷徑與系統。"),
        BetaFeature(id: 15, title: "SharePlay", detail: "以 GroupActivities 提供雙人同步活動入口。"),
        BetaFeature(id: 16, title: "動態通知中心", detail: "彙整 App 內提醒與未讀狀態。"),
        BetaFeature(id: 17, title: "離線智慧快取", detail: "暫存可離線讀取的內容，恢復連線後同步。"),
        BetaFeature(id: 18, title: "互動式 PDF", detail: "提供 PDF 檢視與互動入口。"),
        BetaFeature(id: 19, title: "討論區", detail: "主題、文字、回覆、多層串、編輯刪除、時間、即時同步與公告連結。"),
        BetaFeature(id: 20, title: "即時訊息", detail: "雙人一對一文字訊息、已讀未讀、時間、編輯刪除、通知、離線快取同步。"),
        BetaFeature(id: 21, title: "雙人計點系統", detail: "雙方餘額與流水紀錄；管理端加扣分、規則管理與撤銷，需交易一致性保護。")
    ]
    var body: some View { List(items) { item in VStack(alignment: .leading, spacing: 5) { Text("\(item.id). \(item.title)").font(.headline); Text(item.detail).font(.subheadline).foregroundStyle(.secondary); Text("功能入口 / 整合階段").font(.caption).foregroundStyle(.orange) } }.navigationTitle("Beta 實驗室") }
}
struct DiscussionView: View { var body: some View { PlaceholderScreen(title: "討論區", symbol: "bubble.left.and.bubble.right", detail: "已建立主題與回覆資料模型。完成雙人身份與資料庫安全規則後啟用雲端同步。") .navigationTitle("討論區") } }
struct MessagesView: View { var body: some View { PlaceholderScreen(title: "即時訊息", symbol: "message", detail: "已建立訊息、已讀與編輯時間資料模型。雲端即時同步需接上既有安全規則。") .navigationTitle("即時訊息") } }
struct PointsView: View { var body: some View { PlaceholderScreen(title: "雙人計點", symbol: "star.circle", detail: "已建立點數交易模型。正式啟用需以資料庫交易確保餘額與流水一致，並限制管理員權限。") .navigationTitle("雙人計點") } }

struct PlaceholderScreen: View { let title: String; let symbol: String; let detail: String; var body: some View { VStack(spacing: 12) { Image(systemName: symbol).font(.largeTitle).foregroundStyle(.secondary); Text(title).font(.title2.bold()); Text(detail).multilineTextAlignment(.center).foregroundStyle(.secondary) }.padding().frame(maxWidth: .infinity, maxHeight: .infinity) } }
