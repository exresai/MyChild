import SwiftUI

struct MainView: View {
    @EnvironmentObject private var viewModel: AppViewModel
    @State private var activeSheet: MainSheet?

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading) {
                    HStack(alignment: .top) {
                        VStack(alignment: .leading) {
                            Text("Доброе утро")
                                .font(.largeTitle.bold())
                                .foregroundStyle(.white)
                            Text("Вы справляетесь прекрасно")
                                .font(.headline)
                                .foregroundStyle(.white.opacity(0.86))
                        }

                        Spacer()

                        Button {
                            activeSheet = .addChild
                        } label: {
                            Image(systemName: "plus")
                                .font(.title2.bold())
                                .foregroundStyle(.white)
                                .padding()
                                .background(.pink.gradient, in: Circle())
                        }
                        .accessibilityLabel("Добавить ребенка")
                    }

                    if viewModel.children.isEmpty {
                        ContentUnavailableView {
                            Label("Вы пока не добавили еще детей", systemImage: "figure.and.child.holdinghands")
                        } description: {
                            Text("Добавьте ребенка, чтобы вести записи о питании, сне, росте, весе и событиях.")
                        } actions: {
                            Button("Добавить ребенка") {
                                activeSheet = .addChild
                            }
                            .buttonStyle(.borderedProminent)
                            .tint(.pink)
                        }
                        .padding()
                        .glassPanel()
                    } else {
                        ForEach(viewModel.children) { child in
                            Button {
                                activeSheet = .childDetails(child)
                            } label: {
                                ChildPillView(child: child)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
                .padding()
            }
            .screenBackground()
            .navigationBarTitleDisplayMode(.inline)
            .sheet(item: $activeSheet) { sheet in
                switch sheet {
                case .addChild:
                    AddChildView()
                        .environmentObject(viewModel)
                case .childDetails(let child):
                    ChildDetailsView(child: child)
                        .environmentObject(viewModel)
                }
            }
        }
    }
}

private enum MainSheet: Identifiable {
    case addChild
    case childDetails(Child)

    var id: String {
        switch self {
        case .addChild:
            return "addChild"
        case .childDetails(let child):
            return child.id.uuidString
        }
    }
}
