class Solution {
    func longestCommonPrefix(_ strs: [String]) -> String {
        var lcp = ""
        let arrStrs = strs.map { Array($0) }
        let slen = arrStrs.map { $0.count }.min() ?? 0

        for i in 0..<slen {
            let letter = arrStrs[0][i]
            var flag = true

            for s in arrStrs {
                if s[i] != letter {
                    return lcp
                }
            }
            lcp.append(letter)
        }
        return lcp
    }
}
