import Foundation

public enum Chapter01_BasicEconomicConcepts: ChapterModule {
    public static let id = ChapterID(code: "P1-C01", nameZH: "基本經濟概念")

    // Static lazy initialization prevents heavy upfront allocations
    public static let questions: [Question] = {
        var qs: [Question] = []
        qs.append(Question(
            id: "C01-Q01",
            chapter: id,
            type: .singleChoice,
            textZH: "經濟學中『稀缺』一詞指的是：",
            choices: [
                Choice(id: "A", text: "資源有限而慾望無限", isCorrect: true),
                Choice(id: "B", text: "價格高的商品"),
                Choice(id: "C", text: "政府限制供應的物品"),
                Choice(id: "D", text: "難以購買的名牌")
            ],
            explanationZH: "稀缺性源於資源稀少與慾望無限的矛盾。",
            difficulty: 1
        ))
        qs.append(Question(
            id: "C01-Q02",
            chapter: id,
            type: .trueFalse,
            textZH: "機會成本是指放棄的次佳選擇的價值。",
            choices: [Choice(id: "T", text: "正確", isCorrect: true), Choice(id: "F", text: "錯誤")],
            explanationZH: "定義題。",
            difficulty: 1
        ))
        qs.append(Question(
            id: "C01-Q03",
            chapter: id,
            type: .singleChoice,
            textZH: "下列哪項屬於正面經濟學命題？",
            choices: [
                Choice(id: "A", text: "政府應該降低稅率"),
                Choice(id: "B", text: "最低工資會導致部分失業", isCorrect: true),
                Choice(id: "C", text: "富人應繳更多稅"),
                Choice(id: "D", text: "教育更重要於醫療")
            ],
            explanationZH: "正面命題可被實證檢驗。",
            difficulty: 2
        ))
        qs.append(Question(
            id: "C01-Q04",
            chapter: id,
            type: .singleChoice,
            textZH: "下列哪項不屬於經濟問題的三大核心？",
            choices: [
                Choice(id: "A", text: "生產什麼"),
                Choice(id: "B", text: "如何生產"),
                Choice(id: "C", text: "為誰生產"),
                Choice(id: "D", text: "如何分配政治權力", isCorrect: true)
            ],
            explanationZH: nil,
            difficulty: 1
        ))
        qs.append(Question(
            id: "C01-Q05",
            chapter: id,
            type: .multipleChoice,
            textZH: "對於經濟模型的描述，哪些正確？",
            choices: [
                Choice(id: "A", text: "是對現實的簡化", isCorrect: true),
                Choice(id: "B", text: "所有假設必須完全真實"),
                Choice(id: "C", text: "可用於預測", isCorrect: true),
                Choice(id: "D", text: "越複雜越好")
            ],
            explanationZH: "模型強調關鍵關係，並非越複雜越好。",
            difficulty: 2
        ))
        qs.append(Question(
            id: "C01-Q06",
            chapter: id,
            type: .singleChoice,
            textZH: "經濟學中的『邊際』概念最接近以下哪一項？",
            choices: [
                Choice(id: "A", text: "平均"),
                Choice(id: "B", text: "額外一單位", isCorrect: true),
                Choice(id: "C", text: "總量"),
                Choice(id: "D", text: "固定")
            ],
            explanationZH: nil,
            difficulty: 1
        ))
        qs.append(Question(
            id: "C01-Q07",
            chapter: id,
            type: .singleChoice,
            textZH: "生產可能曲線 (PPC) 向外移動可能由於：",
            choices: [
                Choice(id: "A", text: "技術進步", isCorrect: true),
                Choice(id: "B", text: "失業上升"),
                Choice(id: "C", text: "資源被閒置"),
                Choice(id: "D", text: "需求增加")
            ],
            explanationZH: "技術進步或資源增加會使PPC外移。",
            difficulty: 2
        ))
        qs.append(Question(
            id: "C01-Q08",
            chapter: id,
            type: .singleChoice,
            textZH: "在PPC上由一點移至另一點代表：",
            choices: [
                Choice(id: "A", text: "效率改變"),
                Choice(id: "B", text: "資源總量改變"),
                Choice(id: "C", text: "生產組合的取捨", isCorrect: true),
                Choice(id: "D", text: "技術退步")
            ],
            explanationZH: nil,
            difficulty: 1
        ))
        qs.append(Question(
            id: "C01-Q09",
            chapter: id,
            type: .trueFalse,
            textZH: "正面與規範經濟學在分析方法上相同。",
            choices: [
                Choice(id: "T", text: "正確"),
                Choice(id: "F", text: "錯誤", isCorrect: true)
            ],
            explanationZH: "規範命題涉及價值判斷。",
            difficulty: 1
        ))
        qs.append(Question(
            id: "C01-Q10",
            chapter: id,
            type: .singleChoice,
            textZH: "『看不見的手』概念與哪位經濟學家相關？",
            choices: [
                Choice(id: "A", text: "凱恩斯"),
                Choice(id: "B", text: "亞當·斯密", isCorrect: true),
                Choice(id: "C", text: "馬歇爾"),
                Choice(id: "D", text: "薩繆爾森")
            ],
            explanationZH: nil,
            difficulty: 2
        ))
        return qs
    }()
}
