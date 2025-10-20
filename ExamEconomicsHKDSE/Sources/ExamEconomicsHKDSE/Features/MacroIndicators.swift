import Foundation

public struct MacroIndicator: Codable, Equatable, Identifiable {
    public let id: String
    public let nameZH: String
    public let definitionZH: String
    public let formulaZH: String

    public init(id: String, nameZH: String, definitionZH: String, formulaZH: String) {
        self.id = id
        self.nameZH = nameZH
        self.definitionZH = definitionZH
        self.formulaZH = formulaZH
    }
}

public enum MacroIndicators {
    public static let common: [MacroIndicator] = [
        MacroIndicator(id: "gdp",
                       nameZH: "本地生產總值 (GDP)",
                       definitionZH: "一定時期內本地生產的所有最終商品與服務的市場價值總和。",
                       formulaZH: "GDP = C + I + G + (X − M)"),
        MacroIndicator(id: "unemp",
                       nameZH: "失業率",
                       definitionZH: "勞動人口中正在找工作但未就業者的比例。",
                       formulaZH: "失業率 = 失業人數 / 勞動人口 × 100%"),
        MacroIndicator(id: "cpi",
                       nameZH: "消費物價指數 (CPI)",
                       definitionZH: "衡量一籃子消費品與服務的價格水平變化。",
                       formulaZH: "CPI 通脹率 ≈ (本期CPI − 上期CPI) / 上期CPI × 100%"),
        MacroIndicator(id: "ppi",
                       nameZH: "生產者物價指數 (PPI)",
                       definitionZH: "衡量生產資料出廠價格的變動。",
                       formulaZH: "同 CPI 的計算方式類似"),
        MacroIndicator(id: "nx",
                       nameZH: "淨出口",
                       definitionZH: "一國出口與進口之差額。",
                       formulaZH: "NX = X − M")
    ]
}
