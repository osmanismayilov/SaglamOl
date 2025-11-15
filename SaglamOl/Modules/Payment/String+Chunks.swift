//
//  String+Chunks.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 18.10.25.
//

import Foundation

extension String {
    func chunked(_ size: Int) -> [String] {
        var res: [String] = []; var i = startIndex
        while i < endIndex {
            let j = index(i, offsetBy: size, limitedBy: endIndex) ?? endIndex
            res.append(String(self[i..<j])); i = j
        }
        return res
    }
    func matches(_ pattern: String) -> Bool {
        range(of: pattern, options: .regularExpression) != nil
    }
}
