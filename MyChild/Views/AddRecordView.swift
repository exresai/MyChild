import SwiftUI

struct AddRecordView: View {
    @EnvironmentObject private var viewModel: AppViewModel
    @StateObject private var form = AddRecordFormViewModel()

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack {
                    if viewModel.children.isEmpty {
                        ContentUnavailableView("Сначала добавьте ребенка", systemImage: "person.crop.circle.badge.plus")
                            .padding()
                            .glassPanel()
                    } else {
                        VStack {
                            Text("Новая запись")
                                .font(.title2.bold())

                            childPicker
                            RecordTypeSelector(selection: $form.kind)
                            AddRecordFieldsView(form: form)

                            PrimaryPinkButton(title: "Сохранить запись", isDisabled: !form.canSave) {
                                save()
                            }
                        }
                        .padding()
                        .glassPanel()
                    }
                }
                .padding()
            }
            .screenBackground()
            .navigationTitle("Добавление записи")
            .navigationBarTitleDisplayMode(.inline)
            .alert("Запись сохранена", isPresented: $form.didSave) {
                Button("ОК", role: .cancel) { }
            }
            .onAppear {
                form.selectDefaultChildIfNeeded(from: viewModel.children)
            }
            .onChange(of: viewModel.children) { _, children in
                form.selectDefaultChildIfNeeded(from: children)
            }
        }
    }

    private var childPicker: some View {
        Picker("Ребенок", selection: $form.selectedChildID) {
            ForEach(viewModel.children) { child in
                Text(child.displayName).tag(Optional(child.id))
            }
        }
        .pickerStyle(.menu)
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .stroke(.white.opacity(0.48))
        }
    }

    private func save() {
        guard let record = form.makeRecord() else { return }
        viewModel.addRecord(record)
        form.didSave = true
        form.clearFields()
    }
}

private struct AddRecordFieldsView: View {
    @ObservedObject var form: AddRecordFormViewModel

    var body: some View {
        VStack(alignment: .leading) {
            switch form.kind {
            case .feeding:
                FeedingFieldsView(form: form)
            case .sleep:
                SleepFieldsView(form: form)
            case .weight:
                GlassTextField(title: "Вес", prompt: "13,2 кг", text: $form.weight, keyboard: .decimalPad)
                GlassDatePicker(title: "Дата", selection: $form.date, displayedComponents: .date)
            case .height:
                GlassTextField(title: "Рост", prompt: "92 см", text: $form.height, keyboard: .decimalPad)
                GlassDatePicker(title: "Дата", selection: $form.date, displayedComponents: .date)
            case .event:
                GlassTextField(title: "Заголовок", prompt: "Прогулка", text: $form.eventTitle)
                GlassTextField(title: "Что произошло", prompt: "Опишите событие", text: $form.eventText, axis: .vertical)
                GlassDatePicker(title: "Дата и время", selection: $form.date)
            }
        }
    }
}

private struct FeedingFieldsView: View {
    @ObservedObject var form: AddRecordFormViewModel

    var body: some View {
        VStack(alignment: .leading) {
            Picker("Тип питания", selection: $form.feedingType) {
                ForEach(FeedingType.allCases) { type in
                    Text(type.title).tag(type)
                }
            }
            .pickerStyle(.menu)
            .padding()
            .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
            .overlay {
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .stroke(.white.opacity(0.48))
            }

            if form.feedingType == .formula {
                GlassTextField(title: "Количество", prompt: "200 г", text: $form.grams, keyboard: .decimalPad)
            }

            if form.feedingType == .food {
                GlassTextField(title: "Что кушали", prompt: "Овсяная каша, банан, творог", text: $form.foodText, axis: .vertical)
            }

            if form.feedingType == .breast {
                GlassTextField(title: "Сколько по времени", prompt: "20 мин", text: $form.duration, keyboard: .numberPad)
            }

            GlassDatePicker(title: "Дата и время", selection: $form.date)
            GlassTextField(title: "Заметки", prompt: "Хорошо поела", text: $form.note, axis: .vertical)
        }
    }
}

private struct SleepFieldsView: View {
    @ObservedObject var form: AddRecordFormViewModel

    var body: some View {
        VStack(alignment: .leading) {
            GlassDatePicker(title: "Начало сна", selection: $form.sleepStart)
            GlassDatePicker(title: "Конец сна", selection: $form.sleepEnd)
            Text("Сон: \(Formatters.duration(minutes: form.sleepMinutes))")
                .font(.headline)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
        }
    }
}
