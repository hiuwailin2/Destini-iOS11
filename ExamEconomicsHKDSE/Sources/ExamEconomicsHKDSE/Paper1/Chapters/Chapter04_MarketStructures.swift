import Foundation

public enum Chapter04_MarketStructures: ChapterModule {
    public static let id = ChapterID(code: "P1-C04", nameZH: "市場結構")

    public static let questions: [Question] = {
        var qs: [Question] = []
        qs.append(Question(
            id: "C04-Q01",
            chapter: id,
            type: .singleChoice,
            textZH: "完全競爭市場的特徵不包括：",
            choices: [
                Choice(id: "A", text: "大量買賣雙方"),
                Choice(id: "B", text: "產品同質"),
                Choice(id: "C", text: "自由進出"),
                Choice(id: "D", text: "廠商具有價格決定力", isCorrect: true)
            ],
            explanationZH: nil,
            difficulty: 2
        ))
        qs.append(Question(
            id: "C04-Q02",
            chapter: id,
            type: .singleChoice,
            textZH: "壟斷競爭市場的長期均衡具有：",
            choices: [
                Choice(id: "A", text: "P = MC 且 P = AC", isCorrect: true),
                Choice(id: "B", text: "P > MC 且 P < AC"),
                Choice(id: "C", text: "P < MC 且 P > AC"),
                Choice(id: "D", text: "P = MR > MC")
            ],
            explanationZH: "長期零經濟利潤，價格等於平均成本；但存在壟斷力使 P > MC。這裡題目為概念簡化。",
            difficulty: 3
        ))
        qs.append(Question(
            id: "C04-Q03",
            chapter: id,
            type: .trueFalse,
            textZH: "自然壟斷往往源於規模經濟。",
            choices: [Choice(id: "T", text: "正確", isCorrect: true), Choice(id: "F", text: "錯誤")],
            explanationZH: nil,
            difficulty: 1
        ))
        qs.append(Question(
            id: "C04-Q04",
            chapter: id,
            type: .singleChoice,
            textZH: "完全競爭廠商的短期供給曲線是：",
            choices: [
                Choice(id: "A", text: "MC 曲線在 AVC 以上部分", isCorrect: true),
                Choice(id: "B", text: "ATC 曲線"),
                Choice(id: "C", text: "MR 曲線"),
                Choice(id: "D", text: "MC 曲線在 ATC 以下部分")
            ],
            explanationZH: nil,
            difficulty: 2
        ))
        qs.append(Question(
            id: "C04-Q05",
            chapter: id,
            type: .singleChoice,
            textZH: "壟斷者的邊際收益曲線相對於需求曲線：",
            choices: [
                Choice(id: "A", text: "重合"),
                Choice(id: "B", text: "位於其下方", isCorrect: true),
                Choice(id: "C", text: "位於其上方"),
                Choice(id: "D", text: "相互平行")
            ],
            explanationZH: nil,
            difficulty: 2
        ))
        qs.append(Question(
            id: "C04-Q06",
            chapter: id,
            type: .singleChoice,
            textZH: "完全價格歧視下，壟斷者的消費者剩餘：",
            choices: [
                Choice(id: "A", text: "最大"),
                Choice(id: "B", text: "為零", isCorrect: true),
                Choice(id: "C", text: "等於生產者剩餘"),
                Choice(id: "D", text: "不定")
            ],
            explanationZH: nil,
            difficulty: 3
        ))
        qs.append(Question(
            id: "C04-Q07",
            chapter: id,
            type: .multipleChoice,
            textZH: "寡頭市場的特徵包括：",
            choices: [
                Choice(id: "A", text: "少數廠商", isCorrect: true),
                Choice(id: "B", text: "相互依存", isCorrect: true),
                Choice(id: "C", text: "價格接受者"),
                Choice(id: "D", text: "產品必為同質")
            ],
            explanationZH: nil,
            difficulty: 2
        ))
        qs.append(Question(
            id: "C04-Q08",
            chapter: id,
            type: .trueFalse,
            textZH: "完全競爭廠商在短期內可能獲利或虧損。",
            choices: [Choice(id: "T", text: "正確", isCorrect: true), Choice(id: "F", text: "錯誤")],
            explanationZH: nil,
            difficulty: 1
        ))
        qs.append(Question(
            id: "C04-Q09",
            chapter: id,
            type: .singleChoice,
            textZH: "壟斷競爭與完全競爭的主要差異在於：",
            choices: [
                Choice(id: "A", text: "廠商數量"),
                Choice(id: "B", text: "產品是否同質", isCorrect: true),
                Choice(id: "C", text: "是否自由進出"),
                Choice(id: "D", text: "是否有資訊對稱")
            ],
            explanationZH: nil,
            difficulty: 2
        ))
        qs.append(Question(
            id: "C04-Q10",
            chapter: id,
            type: .singleChoice,
            textZH: "壟斷者的利潤最大化條件為：",
            choices: [
                Choice(id: "A", text: "P = MC"),
                Choice(id: "B", text: "MR = MC", isCorrect: true),
                Choice(id: "C", text: "AR = MR"),
                Choice(id: "D", text: "AC 最低")
            ],
            explanationZH: nil,
            difficulty: 2
        ))
        return qs
    }()
}
