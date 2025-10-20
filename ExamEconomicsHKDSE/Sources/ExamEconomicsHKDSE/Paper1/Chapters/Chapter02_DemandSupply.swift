import Foundation

public enum Chapter02_DemandSupply: ChapterModule {
    public static let id = ChapterID(code: "P1-C02", nameZH: "需求與供給")

    public static let questions: [Question] = {
        var qs: [Question] = []
        qs.append(Question(
            id: "C02-Q01",
            chapter: id,
            type: .singleChoice,
            textZH: "當商品價格上升，其他情況不變，需求量一般會：",
            choices: [
                Choice(id: "A", text: "增加"),
                Choice(id: "B", text: "減少", isCorrect: true),
                Choice(id: "C", text: "不變"),
                Choice(id: "D", text: "先增後減")
            ],
            explanationZH: "需求定律。",
            difficulty: 1
        ))
        qs.append(Question(
            id: "C02-Q02",
            chapter: id,
            type: .singleChoice,
            textZH: "下列哪一項會使需求曲線右移？",
            choices: [
                Choice(id: "A", text: "互補品價格下降", isCorrect: true),
                Choice(id: "B", text: "替代品價格下降"),
                Choice(id: "C", text: "收入下降（正常財）"),
                Choice(id: "D", text: "人口減少")
            ],
            explanationZH: nil,
            difficulty: 2
        ))
        qs.append(Question(
            id: "C02-Q03",
            chapter: id,
            type: .multipleChoice,
            textZH: "下列哪些因素會使供給曲線左移？",
            choices: [
                Choice(id: "A", text: "生產成本上升", isCorrect: true),
                Choice(id: "B", text: "科技進步"),
                Choice(id: "C", text: "稅項增加", isCorrect: true),
                Choice(id: "D", text: "政府提供補貼")
            ],
            explanationZH: nil,
            difficulty: 2
        ))
        qs.append(Question(
            id: "C02-Q04",
            chapter: id,
            type: .trueFalse,
            textZH: "需求變化與需求量變化是同一概念。",
            choices: [
                Choice(id: "T", text: "正確"),
                Choice(id: "F", text: "錯誤", isCorrect: true)
            ],
            explanationZH: "需求變化為曲線移動，需求量變化為沿曲線移動。",
            difficulty: 1
        ))
        qs.append(Question(
            id: "C02-Q05",
            chapter: id,
            type: .singleChoice,
            textZH: "政府實施低於均衡價格的價格上限，結果最可能出現：",
            choices: [
                Choice(id: "A", text: "過剩"),
                Choice(id: "B", text: "短缺", isCorrect: true),
                Choice(id: "C", text: "均衡"),
                Choice(id: "D", text: "黑市價格低於法定價格")
            ],
            explanationZH: nil,
            difficulty: 2
        ))
        qs.append(Question(
            id: "C02-Q06",
            chapter: id,
            type: .singleChoice,
            textZH: "對於劣等財，收入上升時其需求會：",
            choices: [
                Choice(id: "A", text: "上升"),
                Choice(id: "B", text: "下降", isCorrect: true),
                Choice(id: "C", text: "不變"),
                Choice(id: "D", text: "不定")
            ],
            explanationZH: nil,
            difficulty: 2
        ))
        qs.append(Question(
            id: "C02-Q07",
            chapter: id,
            type: .multipleChoice,
            textZH: "假設咖啡與茶是替代品，咖啡價格上升將導致：",
            choices: [
                Choice(id: "A", text: "茶的需求增加", isCorrect: true),
                Choice(id: "B", text: "茶的需求量減少"),
                Choice(id: "C", text: "咖啡的需求量減少", isCorrect: true),
                Choice(id: "D", text: "咖啡的需求增加")
            ],
            explanationZH: nil,
            difficulty: 2
        ))
        qs.append(Question(
            id: "C02-Q08",
            chapter: id,
            type: .singleChoice,
            textZH: "生產者剩餘是指：",
            choices: [
                Choice(id: "A", text: "生產者收到的總收入"),
                Choice(id: "B", text: "生產者願售價格與成交價格之差的總和", isCorrect: true),
                Choice(id: "C", text: "生產成本與收入之差"),
                Choice(id: "D", text: "稅後利潤")
            ],
            explanationZH: nil,
            difficulty: 3
        ))
        qs.append(Question(
            id: "C02-Q09",
            chapter: id,
            type: .singleChoice,
            textZH: "若政府對某商品徵收從量稅，則供給曲線將會：",
            choices: [
                Choice(id: "A", text: "平行上移", isCorrect: true),
                Choice(id: "B", text: "平行下移"),
                Choice(id: "C", text: "向右旋轉"),
                Choice(id: "D", text: "不變")
            ],
            explanationZH: nil,
            difficulty: 3
        ))
        qs.append(Question(
            id: "C02-Q10",
            chapter: id,
            type: .singleChoice,
            textZH: "市場均衡同時滿足：",
            choices: [
                Choice(id: "A", text: "需求量 = 供給量", isCorrect: true),
                Choice(id: "B", text: "價格 = 平均成本"),
                Choice(id: "C", text: "價格 = 邊際成本"),
                Choice(id: "D", text: "價格 = 邊際收益")
            ],
            explanationZH: nil,
            difficulty: 1
        ))
        return qs
    }()
}
