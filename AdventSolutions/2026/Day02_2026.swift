struct Day02_2026: Day {
    let dayNumber = 2
    let input = Input.entriesFromTextFile(named: "Day02_2026").joined()

    private let waypointCycle = ["r", "o", "y", "g", "b", "v"]

    func part1() -> Int {
        var position = 0
        var totalSteps = 0

        for targetColor in input {
            var steps = 0
            while steps == 0 || waypointCycle[position] != String(targetColor) {
                steps += 1
                position += 1

                if position >= waypointCycle.count {
                    position = 0
                }
            }

            totalSteps = totalSteps + steps
        }

        return totalSteps
    }

    func part2() -> Int {
        var remainingCounts = [String: Int]()

        func farthestDestination(from position: Int, among colors: [String]) -> (color: String, steps: Int, newPosition: Int)? {
            var stepsByColor = [String: Int]()
            for color in colors {
                var steps = 0
                var candidatePosition = position
                while steps == 0 || waypointCycle[candidatePosition] != color {
                    steps += 1
                    candidatePosition += 1
                    if candidatePosition >= waypointCycle.count {
                        candidatePosition = 0
                    }
                }

                stepsByColor[color] = steps
            }

            guard let winner = stepsByColor.max(by: { $0.value < $1.value }),
                  let newPosition = waypointCycle.firstIndex(of: winner.key) else {
                return nil
            }

            return (winner.key, winner.value, newPosition)
        }

        for color in input {
            remainingCounts[String(color), default: 0] += 1
        }

        var position = 0
        var totalSteps = 0

        for _ in input {
            let (color, steps, newPosition) = farthestDestination(from: position, among: remainingCounts.filter { $0.value > 0 }.map { $0.key })!

            let remainingCount = remainingCounts[color] ?? 0
            remainingCounts[color] = remainingCount - 1

            position = newPosition
            totalSteps = totalSteps + steps
        }

        return totalSteps
    }
}
