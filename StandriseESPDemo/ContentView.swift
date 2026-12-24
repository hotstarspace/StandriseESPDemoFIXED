import SwiftUI

@main
struct StandriseESPDemoApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .preferredColorScheme(.dark)
        }
    }
}

struct ContentView: View {
    @State private var boxESP = true
    @State private var skeletonESP = false
    @State private var nameESP = true
    @State private var distanceESP = true
    @State private var healthESP = false

    var body: some View {
        NavigationStack {
            VStack(spacing: 18) {
                VStack(alignment: .leading, spacing: 6) {
                    Text("STANDRISE • ESP UI DEMO")
                        .font(.headline.weight(.bold))
                    Text("Демонстрационный макет — не подключён к игре")
                        .font(.caption)
                        .foregroundStyle(.orange)
                }
                .frame(maxWidth: .infinity, alignment: .leading)

                ZStack {
                    RoundedRectangle(cornerRadius: 18)
                        .fill(Color(white: 0.10))
                    VStack {
                        HStack {
                            Text("GAME VIEW PREVIEW")
                                .font(.caption2.weight(.bold))
                                .foregroundStyle(.gray)
                            Spacer()
                            Circle().fill(.green).frame(width: 7, height: 7)
                            Text("DEMO")
                                .font(.caption2)
                                .foregroundStyle(.green)
                        }
                        Spacer()
                        HStack(spacing: 24) {
                            demoPlayer(name: "Player_01", distance: "12 m", health: "100 HP")
                            demoPlayer(name: "Player_02", distance: "28 m", health: "75 HP")
                        }
                        Spacer()
                        Text("Здесь показаны условные данные")
                            .font(.caption2)
                            .foregroundStyle(.gray)
                    }
                    .padding(16)
                }
                .frame(height: 250)

                VStack(spacing: 0) {
                    toggleRow("Box ESP", detail: "Рамки вокруг условных целей", value: $boxESP)
                    Divider()
                    toggleRow("Skeleton ESP", detail: "Схематичный скелет", value: $skeletonESP)
                    Divider()
                    toggleRow("Name ESP", detail: "Имена в демо-превью", value: $nameESP)
                    Divider()
                    toggleRow("Distance ESP", detail: "Условная дистанция", value: $distanceESP)
                    Divider()
                    toggleRow("Health ESP", detail: "Условное здоровье", value: $healthESP)
                }
                .padding(.horizontal, 14)
                .background(Color(white: 0.10), in: RoundedRectangle(cornerRadius: 16))

                Text("Это только интерфейс-прототип. Он не читает память, сеть или данные Standrise Rework и не показывает настоящих игроков.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity, alignment: .leading)

                Spacer(minLength: 0)
            }
            .padding()
            .navigationTitle("ESP Menu")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    @ViewBuilder
    private func demoPlayer(name: String, distance: String, health: String) -> some View {
        VStack(spacing: 5) {
            if boxESP {
                RoundedRectangle(cornerRadius: 5)
                    .stroke(.green, lineWidth: 2)
                    .frame(width: 82, height: 112)
                    .overlay {
                        VStack(spacing: 3) {
                            if skeletonESP {
                                Image(systemName: "figure.stand")
                                    .font(.system(size: 36))
                                    .foregroundStyle(.cyan)
                            } else {
                                Image(systemName: "person.fill")
                                    .font(.system(size: 32))
                                    .foregroundStyle(.gray)
                            }
                            if healthESP {
                                Text(health)
                                    .font(.system(size: 9, weight: .bold))
                                    .foregroundStyle(.green)
                            }
                        }
                    }
            } else {
                Image(systemName: "person.fill")
                    .font(.system(size: 54))
                    .frame(width: 82, height: 112)
                    .foregroundStyle(.gray)
            }
            if nameESP {
                Text(name).font(.caption2.weight(.bold)).foregroundStyle(.white)
            }
            if distanceESP {
                Text(distance).font(.caption2).foregroundStyle(.cyan)
            }
        }
    }

    private func toggleRow(_ title: String, detail: String, value: Binding<Bool>) -> some View {
        Toggle(isOn: value) {
            VStack(alignment: .leading, spacing: 3) {
                Text(title).font(.body.weight(.semibold))
                Text(detail).font(.caption).foregroundStyle(.secondary)
            }
        }
        .tint(.green)
        .padding(.vertical, 10)
    }
}
