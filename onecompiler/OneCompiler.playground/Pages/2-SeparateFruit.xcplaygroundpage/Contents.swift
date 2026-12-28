import Foundation

func sortFruit(_ fruit: [String]) -> Int {
  let apple: String = "a"
  let orange: String = "o"
  var lastAppleIndex: Int = 0
  var lastOrangeIndex: Int = 0

  var arranjedFruits: [String] = []

  print("fruit", fruit)
  guard !fruit.isEmpty else { return 0 }

  guard fruit.filter { $0 != apple && $0 != orange }.isEmpty else { return 0 }

  var count: Int = 0
  var lastIndex: Int = fruit.count - 1
  print("lastIndex", lastIndex)

  for index in 0...lastIndex {
    print("index", index)

    if fruit[index] == orange {
      let nextIndex = index + 1
      if fruit[nextIndex] == apple {
        arranjedFruits[index] = apple
        arranjedFruits[nextIndex] = orange

        lastAppleIndex = index
        lastOrangeIndex = nextIndex
        count += 1

        let nextTryIndex: Int = lastOrangeIndex + 1

        for nextTryIndex...lastIndex {
          if fruit[nextTryIndex] == apple {
            if fruit[nextTryIndex - 1] == orange {
              arranjedFruits[nextTryIndex - 1] = apple
              arranjedFruits[nextTryIndex] = orange
              count += 1
            }
          }
        }
      }
    }
  }

  print("count", count)
  print("arranjedFruits", arranjedFruits)
   return count
}

// --- Do not modify below this line ---
if let line = readLine() {
    // Cleans brackets, quotes, and commas so both `o a a` and `["o", "a", "a"]` work
    let cleaned = line.replacingOccurrences(of: "[", with: "")
                      .replacingOccurrences(of: "]", with: "")
                      .replacingOccurrences(of: "\"", with: "")
                      .replacingOccurrences(of: "'", with: "")
                      .replacingOccurrences(of: ",", with: " ")

    let fruit = cleaned.split(separator: " ").map { String($0) }
    print(sortFruit(fruit))
} else {
    print(sortFruit([]))
}

sortFruit(["o", "a"])
sortFruit(["a", "o", "a"])
sortFruit(["o", "a", "a"])
sortFruit(["o", "o", "a"])
sortFruit(["o", "a", "o", "a"])
