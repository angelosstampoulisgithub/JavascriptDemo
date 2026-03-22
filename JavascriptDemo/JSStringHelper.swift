//
//  JSStringHelper.swift
//  JavascriptDemo
//
//  Created by Angelos Staboulis on 22/3/26.
//

import Foundation
import JavaScriptCore

struct JSStringHelper {
    private let object: JSValue

    init(_ value: String, in context: JSContext) {
        let cls = context.objectForKeyedSubscript("StringHelper")!
        self.object = cls.construct(withArguments: [value])!
    }

    func reverse() -> String {
        object.invokeMethod("reverse", withArguments: [])?
              .invokeMethod("get", withArguments: [])?
              .toString() ?? ""
    }
    
    func capitalize() -> String {
        object.invokeMethod("capitalize", withArguments: [])?
                .invokeMethod("get", withArguments: [])?
                .toString() ?? ""
    }
    func count(subString:String) -> Int32 {
        object.invokeMethod("count", withArguments: [subString])?
              .toInt32() ?? 0
    }
    func length() -> Int32 {
        object.invokeMethod("length", withArguments: [])?
              .toInt32() ?? 0
    }
}
