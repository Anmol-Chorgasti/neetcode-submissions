class Solution {
    func decodeString(_ s: String) -> String {
        // maybe a stack based approach could work
        // some form of pop and push such that at the end
        // we have a stack that contains our final string
        var countStack : [Int] = []
        var stringStack : [String] = []
        var currNum = 0
        var currStr = ""

        for c in s {
            if c.isNumber {
                currNum = currNum * 10 + Int(String(c))!
            } else {
                if c == "[" {
                    countStack.append(currNum)
                    stringStack.append(currStr)
                    currNum = 0
                    currStr = ""
                } else if c == "]" {
                    let repCount = countStack.removeLast()
                    let prev = stringStack.removeLast()
                    currStr = prev + String(repeating : currStr, count : repCount)
                } else {
                    currStr += String(c)
                }
            }
        }
        return currStr
    }
}
