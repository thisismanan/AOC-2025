import Algorithms

struct Day01: AdventDay {
  
  var data: String
  
  var entities: [String] {
    data.components(separatedBy: .newlines)
  }
  
  func part1() async throws -> Int {
    var curr = 50
    var ans = 0
    for i in entities {
      let instruction = parseInstruction(i)
      switch instruction.direction {
      case .L:
        curr = ((curr - instruction.value) % 100 + 100) % 100
      case .R:
        curr = (curr + instruction.value) % 100
      }
      print(curr)
      
      if curr == 0 {
        ans += 1
      }
    }
    return ans
  }
  
  
}

extension Day01 {
  
  enum Direction: String, Codable {
    case L
    case R
  }
  
  struct Instruction: Codable {
    let direction: Direction
    let value: Int
  }
  
  func parseInstruction(_ str: String) -> Instruction {
    guard !str.isEmpty else { return .init(direction: .L, value: 0) }
    let dir = str.first == "L" ? Direction.L : Direction.R
    let value = Int(str.dropFirst())
    
    return .init(direction: dir, value: value ?? 0)
  }
}
