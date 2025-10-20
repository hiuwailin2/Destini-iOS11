import Foundation

public enum Chapter05_MacroEconomy: ChapterModule {
    public static let id = ChapterID(code: "P1-C05", nameZH: "宏觀經濟")

    public static let questions: [Question] = {
        var qs: [Question] = []
        qs.append(Question(
            id: "C05-Q01",
            chapter: id,
            type: .singleChoice,
            textZH: "以下哪一項屬於計算 GDP 的支出法項目？",
            choices: [
                Choice(id: "A", text: "家庭消費 (C)", isCorrect: true),
                Choice(id: "B", text: "股票買賣"),
                Choice(id: "C", text: "二手車交易"),
                Choice(id: "D", text: "私人間贈與")
            ],
            explanationZH: nil,
            difficulty: 1
        ))
        qs.append(Question(
            id: "C05-Q02",
            chapter: id,
            type: .singleChoice,
            textZH: "失業率上升最可能出現在：",
            choices: [
                Choice(id: "A", text: "經濟擴張"),
                Choice(id: "B", text: "經濟衰退", isCorrect: true),
                Choice(id: "C", text: "充分就業"),
                Choice(id: "D", text: "通貨膨脹加速期")
            ],
            explanationZH: nil,
            difficulty: 1
        ))
        qs.append(Question(
            id: "C05-Q03",
            chapter: id,
            type: .trueFalse,
            textZH: "名義 GDP 上升一定表示實質 GDP 上升。",
            choices: [Choice(id: "T", text: "正確"), Choice(id: "F", text: "錯誤", isCorrect: true)],
            explanationZH: "名義 GDP 受價格水平影響。",
            difficulty: 1
        ))
        qs.append(Question(
            id: "C05-Q04",
            chapter: id,
            type: .singleChoice,
            textZH: "通貨膨脹通常以哪一指數衡量？",
            choices: [
                Choice(id: "A", text: "PPI"),
                Choice(id: "B", text: "CPI", isCorrect: true),
                Choice(id: "C", text: "GDP 平減指數"),
                Choice(id: "D", text: "M2")
            ],
            explanationZH: nil,
            difficulty: 2
        ))
        qs.append(Question(
            id: "C05-Q05",
            chapter: id,
            type: .singleChoice,
            textZH: "緊縮性財政政策包括：",
            choices: [
                Choice(id: "A", text: "增加政府支出"),
                Choice(id: "B", text: "減稅"),
                Choice(id: "C", text: "減少政府支出", isCorrect: true),
                Choice(id: "D", text: "擴大貨幣供應")
            ],
            explanationZH: nil,
            difficulty: 2
        ))
        qs.append(Question(
            id: "C05-Q06",
            chapter: id,
            type: .singleChoice,
            textZH: "在凱恩斯交叉模型中，均衡產出滿足：",
            choices: [
                Choice(id: "A", text: "Y = AS"),
                Choice(id: "B", text: "Y = AD", isCorrect: true),
                Choice(id: "C", text: "S = I"),
                Choice(id: "D", text: "MPC = MPS")
            ],
            explanationZH: nil,
            difficulty: 3
        ))
        qs.append(Question(
            id: "C05-Q07",
            chapter: id,
            type: .singleChoice,
            textZH: "若邊際消費傾向 MPC = 0.8，支出乘數約為：",
            choices: [
                Choice(id: "A", text: "2"),
                Choice(id: "B", text: "4"),
                Choice(id: "C", text: "5", isCorrect: true),
                Choice(id: "D", text: "8")
            ],
            explanationZH: "1/(1−MPC) = 1/0.2 = 5。",
            difficulty: 2
        ))
        qs.append(Question(
            id: "C05-Q08",
            chapter: id,
            type: .trueFalse,
            textZH: "長期菲利普斯曲線是垂直的。",
            choices: [Choice(id: "T", text: "正確", isCorrect: true), Choice(id: "F", text: "錯誤")],
            explanationZH: nil,
            difficulty: 2
        ))
        qs.append(Question(
            id: "C05-Q09",
            chapter: id,
            type: .singleChoice,
            textZH: "中央銀行提高貼現率屬於：",
            choices: [
                Choice(id: "A", text: "擴張性貨幣政策"),
                Choice(id: "B", text: "緊縮性貨幣政策", isCorrect: true),
                Choice(id: "C", text: "擴張性財政政策"),
                Choice(id: "D", text: "緊縮性財政政策")
            ],
            explanationZH: nil,
            difficulty: 2
        ))
        qs.append(Question(
            id: "C05-Q10",
            chapter: id,
            type: .multipleChoice,
            textZH: "可能導致總需求曲線右移的因素包括：",
            choices: [
                Choice(id: "A", text: "政府增加支出", isCorrect: true),
                Choice(id: "B", text: "利率上升"),
                Choice(id: "C", text: "預期收入增加", isCorrect: true),
                Choice(id: "D", text: "稅率上升")
            ],
            explanationZH: nil,
            difficulty: 2
        ))
        return qs
    }()
}
