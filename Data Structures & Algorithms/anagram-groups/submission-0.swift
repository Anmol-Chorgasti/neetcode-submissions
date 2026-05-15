class Solution {
    func groupAnagrams(_ strs: [String]) -> [[String]] {
        let sortStrs = strs.map { String($0.sorted()) }
        var hashMap = [String : [Int]]()
        for i in 0..<sortStrs.count {
            hashMap[sortStrs[i], default : []].append(i)
        }
        var ans = [[String]]()
        for (key, value) in hashMap {
            var tempArr = [String]()
            for i in value {
                tempArr.append(strs[i])
            }
            ans.append(tempArr)
        }
        return ans
    }
}
