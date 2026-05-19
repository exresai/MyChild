import SwiftUI

struct RootTabView: View {
    var body: some View {
        TabView {
            MainView()
                .tabItem {
                    Label("Главная", systemImage: "house.fill")
                }

            HistoryView()
                .tabItem {
                    Label("История", systemImage: "clock.fill")
                }

            AddRecordView()
                .tabItem {
                    Label("Запись", systemImage: "plus.circle.fill")
                }
        }
        .tint(.pink)
    }
}
