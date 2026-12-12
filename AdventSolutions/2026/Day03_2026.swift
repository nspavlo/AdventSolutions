struct Day03_2026: Day {
    let dayNumber = 3
    let entries = Input.entriesFromTextFile(named: "Day03_2026")
    let symbol: Character = "#"

    func part1() -> Int {
        let trees = findTrees()
        var squareCount = 0

        for (index, treeA) in trees.enumerated() {
            for treeB in trees[(index + 1)...] {
                if treeA.row == treeB.row {
                    let rowShift = treeB.column - treeA.column
                    let bottomRowIndex = treeA.row + rowShift

                    if entries.indices.contains(bottomRowIndex) {
                        let row = Array(entries[bottomRowIndex])
                        if !row.isEmpty, row[treeA.column] == symbol && row[treeB.column] == symbol {
                            squareCount += 1
                        }
                    }
                }
            }
        }

        return squareCount
    }

    func part2() -> Int {
        let trees = findTrees()
        var squareCount = 0

        for (index, treeA) in trees.enumerated() {
            for treeB in trees[(index + 1)...] {
                let rowShift = treeB.column - treeA.column
                let colShift = treeA.row - treeB.row

                let rowIndexA = treeA.row + rowShift
                let rowIndexB = treeB.row + rowShift

                if entries.indices.contains(rowIndexA) && entries.indices.contains(rowIndexB) {
                    let rowA = Array(entries[rowIndexA])
                    let rowB = Array(entries[rowIndexB])

                    let colA = treeA.column + colShift
                    let colB = treeB.column + colShift

                    if colA >= 0, colB >= 0, colA <= rowA.count, colB <= rowA.count, colShift <= 0 {
                        if rowA.indices.contains(colA),
                           rowB.indices.contains(colB),
                           rowA[colA] == symbol,
                           rowB[colB] == symbol {
                            squareCount += 1
                        }
                    }
                }
            }
        }

        print("Final matches: \(squareCount / 2)")

        return squareCount
    }

    private func findTrees() -> [Coordinate] {
        var trees = [Coordinate]()
        for (rowIndex, row) in entries.enumerated() {
            for (columnIndex, cell) in row.enumerated() {
                if cell == symbol {
                    trees.append(Coordinate(row: rowIndex, column: columnIndex))
                }
            }
        }
        return trees
    }

    private struct Coordinate {
        let row: Int
        let column: Int
    }
}
