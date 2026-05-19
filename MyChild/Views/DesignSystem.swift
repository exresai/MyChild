import SwiftUI

extension RecordKind {
    var color: Color {
        switch self {
        case .feeding: Color(red: 0.96, green: 0.32, blue: 0.58)
        case .sleep: Color(red: 0.56, green: 0.38, blue: 0.84)
        case .weight: Color(red: 0.93, green: 0.58, blue: 0.08)
        case .height: Color(red: 0.40, green: 0.74, blue: 0.35)
        case .event: Color(red: 0.94, green: 0.38, blue: 0.55)
        }
    }
}

extension View {
    func screenBackground() -> some View {
        background {
            Image("Background")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
                .ignoresSafeArea()
        }
    }

    func glassPanel() -> some View {
        background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 30, style: .continuous))
            .overlay {
                RoundedRectangle(cornerRadius: 30, style: .continuous)
                    .stroke(.white.opacity(0.58))
            }
            .shadow(color: .black.opacity(0.10), radius: 18)
    }
}

enum Formatters {
    static let day: DateFormatter = {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "ru_RU")
        formatter.dateStyle = .long
        return formatter
    }()

    static let time: DateFormatter = {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "ru_RU")
        formatter.timeStyle = .short
        formatter.dateStyle = .none
        return formatter
    }()

    static func age(from date: Date, to now: Date = .now) -> String {
        let components = Calendar.current.dateComponents([.year, .month], from: date, to: now)
        let years = components.year ?? 0
        let months = components.month ?? 0

        if years == 0 {
            return "\(months) \(plural(months, one: "месяц", few: "месяца", many: "месяцев"))"
        }

        if months == 0 {
            return "\(years) \(plural(years, one: "год", few: "года", many: "лет"))"
        }

        return "\(years) \(plural(years, one: "год", few: "года", many: "лет")) \(months) \(plural(months, one: "месяц", few: "месяца", many: "месяцев"))"
    }

    static func duration(minutes: Int) -> String {
        let hours = minutes / 60
        let minutes = minutes % 60

        if hours == 0 {
            return "\(minutes) мин"
        }

        if minutes == 0 {
            return "\(hours) ч"
        }

        return "\(hours) ч \(minutes) мин"
    }

    private static func plural(_ value: Int, one: String, few: String, many: String) -> String {
        let mod10 = value % 10
        let mod100 = value % 100

        if mod10 == 1 && mod100 != 11 { return one }
        if (2...4).contains(mod10) && !(12...14).contains(mod100) { return few }
        return many
    }
}
