import Foundation

public enum Chapter03_Elasticity: ChapterModule {
    public static let id = ChapterID(code: "P1-C03", nameZH: "彈性")

    public static let questions: [Question] = {
        var qs: [Question] = []
        qs.append(Question(
            id: "C03-Q01",
            chapter: id,
            type: .singleChoice,
            textZH: "若需求價格彈性絕對值大於 1，則屬於：",
            choices: [
                Choice(id: "A", text: "富有彈性", isCorrect: true),
                Choice(id: "B", text: "缺乏彈性"),
                Choice(id: "C", text: "單位彈性"),
                Choice(id: "D", text: "完全無彈性")
            ],
            explanationZH: nil,
            difficulty: 1
        ))
        qs.append(Question(
            id: "C03-Q02",
            chapter: id,
            type: .singleChoice,
            textZH: "當價格下降且需求富有彈性時，總收入將：",
            choices: [
                Choice(id: "A", text: "增加", isCorrect: true),
                Choice(id: "B", text: "減少"),
                Choice(id: "C", text: "不變"),
                Choice(id: "D", text: "先增後減")
            ],
            explanationZH: "TR = P×Q，富有彈性時 Q 的變化主導。",
            difficulty: 2
        ))
        qs.append(Question(
            id: "C03-Q03",
            chapter: id,
            type: .multipleChoice,
            textZH: "下列哪些因素會使需求價格彈性較大？",
            choices: [
                Choice(id: "A", text: "替代品多", isCorrect: true),
                Choice(id: "B", text: "商品佔收入比重高", isCorrect: true),
                Choice(id: "C", text: "考慮時間較短"),
                Choice(id: "D", text: "必需品")
            ],
            explanationZH: nil,
            difficulty: 2
        ))
        qs.append(Question(
            id: "C03-Q04",
            chapter: id,
            type: .trueFalse,
            textZH: "交叉價格彈性為負表示兩商品為互補品。",
            choices: [
                Choice(id: "T", text: "正確", isCorrect: true),
                Choice(id: "F", text: "錯誤")
            ],
            explanationZH: nil,
            difficulty: 1
        ))
        qs.append(Question(
            id: "C03-Q05",
            chapter: id,
            type: .singleChoice,
            textZH: "收入彈性為負的商品為：",
            choices: [
                Choice(id: "A", text: "正常財"),
                Choice(id: "B", text: "奢侈品"),
                Choice(id: "C", text: "劣等財", isCorrect: true),
                Choice(id: "D", text: "互補品")
            ],
            explanationZH: nil,
            difficulty: 2
        ))
        qs.append(Question(
            id: "C03-Q06",
            chapter: id,
            type: .singleChoice,
            textZH: "若供給完全無彈性，供給曲線為：",
            choices: [
                Choice(id: "A", text: "水平線"),
                Choice(id: "B", text: "垂直線", isCorrect: true),
                Choice(id: "C", text: "向右上方斜直線"),
                Choice(id: "D", text: "向右下方斜直線")
            ],
            explanationZH: nil,
            difficulty: 1
        ))
        qs.append(Question(
            id: "C03-Q07",
            chapter: id,
            type: .singleChoice,
            textZH: "若線性需求曲線為 P = 20 − Q，當 P = 10 時的點彈性約為：",
            markdown: "使用點彈性公式 E_d = (1/b)×(P/Q)",
            choices: [
                Choice(id: "A", text: "1.0", isCorrect: true),
                Choice(id: "B", text: "2.0"),
                Choice(id: "C", text: "0.5"),
                Choice(id: "D", text: "-2.0")
            ],
            explanationZH: "b = −1，Q = 10，E_d = (1/−1)×(10/10) = −1，彈性絕對值為 1。",
            difficulty: 3
        ))
        qs.append(Question(
            id: "C03-Q08",
            chapter: id,
            type: .singleChoice,
            textZH: "點彈性與弧彈性的差異主要在於：",
            choices: [
                Choice(id: "A", text: "是否使用微分與中點公式", isCorrect: true),
                Choice(id: "B", text: "是否考慮供給"),
                Choice(id: "C", text: "是否考慮通脹"),
                Choice(id: "D", text: "是否考慮成本")
            ],
            explanationZH: nil,
            difficulty: 2
        ))
        qs.append(Question(
            id: "C03-Q09",
            chapter: id,
            type: .trueFalse,
            textZH: "沿同一直線需求曲線向右下移動，需求價格彈性的絕對值會下降。",
            choices: [
                Choice(id: "T", text: "正確", isCorrect: true),
                Choice(id: "F", text: "錯誤")
            ],
            explanationZH: nil,
            difficulty: 2
        ))
        qs.append(Question(
            id: "C03-Q10",
            chapter: id,
            type: .multipleChoice,
            textZH: "舉例下列哪些情況可用彈性概念解釋？",
            choices: [
                Choice(id: "A", text: "奢侈品降價後收入下降", isCorrect: true),
                Choice(id: "B", text: "必需品漲價後商家收入上升", isCorrect: true),
                Choice(id: "C", text: "咖啡價格上升導致茶的銷量上升", isCorrect: true),
                Choice(id: "D", text: "政府補貼導致成本上升")
            ],
            explanationZH: nil,
            difficulty: 2
        ))
        return qs
    }()
}
