struct Day04_2026: Day {
    let dayNumber = 4
    let entries = Input.entriesFromTextFile(named: "Day04_2026")

    func part1() -> Int {
        let wildcard: Character = "?"
        var totalInstructions = 0

        func repeatingPatternLength(for entry: String) -> Int {
            var pattern = ""
            for character in entry {
                if pattern.first == character {
                    print("Attempt to solve with \(character) in \(pattern), pattern count: \(pattern.count), entry count: \(entry.count)")
                    let repeatCount = (entry.count + pattern.count - 1) / pattern.count
                    let repeatedPattern = String(String(repeating: pattern, count: repeatCount).prefix(entry.count))

                    if (repeatedPattern == entry) {
                        print("result: \(repeatedPattern), pattern: \(pattern), instructions: \(pattern.count)")
                        return pattern.count
                    }
                }
                pattern.append(character)
            }

            return entry.count
        }

        func generateVariants(for entry: String, using knownSymbols: Set<Character>) -> [String] {
            var variants = [entry]

            while variants.contains(where: { $0.contains(wildcard) }) {
                var nextVariants = [String]()

                for variant in variants {
                    guard let wildcardIndex = variant.firstIndex(of: wildcard) else {
                        nextVariants.append(variant)
                        continue
                    }

                    for symbol in knownSymbols {
                        var candidate = variant
                        candidate.replaceSubrange(wildcardIndex...wildcardIndex, with: String(symbol))
                        nextVariants.append(candidate)
                    }
                }

                variants = nextVariants
            }

            return variants
        }

        for entry in entries {
            let knownSymbols = Set(entry.filter{ $0 != wildcard })
            let wildcards = entry.enumerated().filter({ $0.1 == wildcard })

            if wildcards.isEmpty {
                totalInstructions += repeatingPatternLength(for: entry)
            } else if entry.count == wildcards.count {
                totalInstructions += 1
            } else {
                let variants = generateVariants(for: entry, using: knownSymbols)
                if let shortestLength = variants.map({ repeatingPatternLength(for: $0) }).min() {
                    totalInstructions += shortestLength
                }
            }
        }

        print("Total instructions: \(totalInstructions)")

        return totalInstructions
    }

    func part2() -> Int {
        0
    }
}
