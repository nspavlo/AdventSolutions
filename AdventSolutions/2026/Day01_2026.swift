struct Day01_2026: Day {
    let dayNumber = 1
    let entries = Input.entriesFromTextFile(named: "Day01_2026")

    func part1() -> Int {
        var counts = [Int: Int]()
        for number in entries.compactMap({ Int($0) }) {
            counts[number, default: 0] += 1
        }

        let result = counts.sorted { $0.value > $1.value }
            .prefix(3)
            .reduce(1) { $0 * $1.0 }

        return result
    }

    func part2() -> Int {
        var counts = [Int: Int]()
        for number in entries.compactMap({ Int($0) }) {
            counts[number, default: 0] += 1
        }

        let result = counts.sorted { $0.value < $1.value }
            .prefix(3)
            .reduce(1) { $0 * $1.0 }

        return result
    }
}
