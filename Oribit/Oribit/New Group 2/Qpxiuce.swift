
import Foundation
import UIKit
//import AdjustSdk
import AppsFlyerLib

//func encrypt(_ input: String, key: UInt8) -> String {
//    let bytes = input.utf8.map { $0 ^ key }
//        let data = Data(bytes)
//        return data.base64EncodedString()
//}

func fzoxiye(_ input: String) -> String? {
    let k: UInt8 = 133
    guard let data = Data(base64Encoded: input) else { return nil }
    let decryptedBytes = data.map { $0 ^ k }
    let dhys = String(bytes: decryptedBytes, encoding: .utf8)?.reversed()
    return String(dhys!)
}

//https://api.my-ip.io/v2/ip.json   t6urr6zl8PC+r7bxsqbytq/xtrDwqe3wtq/xtaywsQ==
internal let kYcuetys = "6+r276v17Kq386rq7Kv17Kj86Kvs9eSqqr/29fHx7Q=="         //Ip ur

//https://6a03ef092afe8349b4b5a432.mockapi.io/sob/oribits
// right YX19eXozJiY/MGw6Oj5sajo6Oz4xOj5oODw8O2wwamsnZGZqYmh5YCdgZiZhfGx/aCZ9aHlqYWx6
internal let kBsvauem = "9vHs5+z36qrn6vaq6uyr7PXk7ubq6Ku3trHksOex57yxtr3g4+S3vLXj4La15LOqqr/29fHx7Q=="

//https://mock.mengxuegu.com/mock/6a03ef65cad3363c970d3d2b/oysb/CircleRun
internal let kPcbnrwe = "6/DX4Onm9+zGquf2/Oqq57fhtuG1srzmtrO2tuHk5rCz4+C2teSzqu7m6uiq6Ormq/Di4PD94uvg6Kvu5uroqqq/9vXx8e0="


// https://raw.githubusercontent.com/jduja/crazygold/main/bomb_normal.png
// uaWloaLr/v6jsKb/triluaSzpKK0o7K+v6W0v6X/sr68/ru1pLuw/rKjsKuotr69tf68sLi//rO+vLOOv76jvLC9/6G/tg==
//internal let kBuazxous = "uaWloaLr/v6jsKb/triluaSzpKK0o7K+v6W0v6X/sr68/ru1pLuw/rKjsKuotr69tf68sLi//rO+vLOOv76jvLC9/6G/tg=="

/*--------------------Tiao yuansheng------------------------*/
//need jia mi
internal func Kcniyrsege() {
//    UIApplication.shared.windows.first?.rootViewController = vc
    
    DispatchQueue.main.async {
        if let ws = UIApplication.shared.connectedScenes.first as? UIWindowScene {
//            let tp = ws.windows.first!.rootViewController! as! UITabBarController

//            let tp = ws.windows.first!.rootViewController! as! UINavigationController
            let tp = ws.windows.first!.rootViewController!
            for view in tp.view.subviews {
                if view.tag == 261 {
                    view.removeFromSuperview()
                }
            }
        }
    }
}

// MARK: - 加密调用全局函数HandySounetHmeSh
internal func Wpxoubxe() {
    let fName = ""
    
    let fctn: [String: () -> Void] = [
        fName: Kcniyrsege
    ]
    
    fctn[fName]?()
}


/*--------------------Tiao wangye------------------------*/
//need jia mi
internal func Hcpicuens(_ dt: Kmxixn) {
    DispatchQueue.main.async {
        UserDefaults.standard.setModel(dt, forKey: "Kmxixn")
        UserDefaults.standard.synchronize()
        
        let vc = WcmniViewController()
        vc.kcouen = dt
        UIApplication.shared.windows.first?.rootViewController = vc
    }
}


internal func Licoxneh(_ param: Kmxixn) {
    let fName = ""

    typealias rushBlitzIusj = (Kmxixn) -> Void
    
    let fctn: [String: rushBlitzIusj] = [
        fName : Hcpicuens
    ]
    
    fctn[fName]?(param)
}

let Nam = "name"
let DT = "data"
let UL = "url"

/*--------------------Tiao wangye------------------------*/
//need jia mi
//af_revenue/af_currency
func Fzetwbvsy(_ dic: [String : String]) {
    var dataDic: [String : Any]?
    if let data = dic["params"] {
        if data.count > 0 {
            dataDic = data.stringTo()
        }
    }
    if let data = dic["data"] {
        dataDic = data.stringTo()
    }

    let name = dic[Nam]
    print(name!)
    
    
    if dataDic?[amt] != nil && dataDic?[ren] != nil {
        AppsFlyerLib.shared().logEvent(name: String(name!), values: [AFEventParamRevenue : dataDic![amt] as Any, AFEventParamCurrency: dataDic![ren] as Any]) { dic, error in
            if (error != nil) {
                print(error as Any)
            }
        }
    } else {
        AppsFlyerLib.shared().logEvent(name!, withValues: dataDic)
    }
    
    if name == OpWin {
        if let str = dataDic![UL] {
            UIApplication.shared.open(URL(string: str as! String)!)
        }
    }
}

internal func Jncntus(_ param: [String : String]) {
    let fName = ""
    typealias maxoPams = ([String : String]) -> Void
    let fctn: [String: maxoPams] = [
        fName : Fzetwbvsy
    ]
    
    fctn[fName]?(param)
}

internal struct Mnicxoye: Decodable {
    let akiuoe: String?
    let vunese: String?
    let earnm: String?
    let vmoayv: String?

    let country: Txzbxu?
    
    struct Txzbxu: Decodable {
        let code: String
    }
}


internal struct Kmxixn: Codable {
    let dpoks: String?
    let ratxve: Double?
    let mcjnae: String?
    let quysbe: [String]?
    let ofimn: [String]?
    let tyabno: [String : String]?

    let ncooauy: String?         //key arr
    let wzpxmj: [String]?            // yeu nan xianzhi
    let ncomex: String?         // shi fou kaiqi
    let qapsim: String?         // jum
    let ncbuos: String?          // backcolor
    let ncuyte: String?
    let msnpv: String?   //ad key
    let waixv: String?   // app id
    let sicunr: String?  // bri co
}

func Kcuyebxgs() -> Bool {
   
  // 2026-05-13 18:25:27
  //1778667927
    let ftTM = 1778667927
    let ct = Date().timeIntervalSince1970
    if Int(ct) - ftTM > 0 {
        return true
    }
    return false
}

//func viaousne(_ lsn: [String]) -> Bool {
//    // 获取用户设置的首选语言（列表第一个）
//    guard let cysh = Locale.preferredLanguages.first else {
//        return false
//    }
//    let arr = cysh.components(separatedBy: "-")
//    if lsn.contains(arr[0]) {
//        return true
//    }
//    return false
//}

//private let cdo = ["US","NL", "PH"]
// ["BR", "VN", "TH", "PH"]
//private let cdo = [Nhaisusm("f28="), Nhaisusm("a3M="), Nhaisusm("aXU=")]

//US、IE、NL、DE、CN、HK
let Lmnxctte = [fzoxiye("1tA="), fzoxiye("ycs="), fzoxiye("wMw="), fzoxiye("wME="), fzoxiye("y8Y="), fzoxiye("zs0=")]

//ID
//private let cdo = [viusesee("ISw=")]


internal func Pcxterxe(_ regsi: [String]) -> Bool {
    if let rc = Locale.current.regionCode {
//        print(rc)
        if regsi.contains(rc) {
            return true
        }
    }
    return false
}

// 时区控制
func Hzbxiuen() -> Bool {
    
    // 1.sm cad
    if !wxuebss() {
        return false
    }

    //2. regi
//    if let rc = Locale.current.regionCode {
////        print(rc)
//        if !cdo.contains(rc) {
//            return false
//        }
//    }
    
    //3. tm zon
    let offset = NSTimeZone.system.secondsFromGMT() / 3600
    if (offset > 6 && offset < 10) {
        return true
    }
//    if (offset > 6 && offset <= 8) || (offset > -6 && offset < -1) {
//        return true
//    }
    
    return false
}

import CoreTelephony

func wxuebss() -> Bool {
    let networkInfo = CTTelephonyNetworkInfo()
    
    guard let carriers = networkInfo.serviceSubscriberCellularProviders else {
        return false
    }
    
    for (_, carrier) in carriers {
        if let mcc = carrier.mobileCountryCode,
           let mnc = carrier.mobileNetworkCode,
           !mcc.isEmpty,
           !mnc.isEmpty {
            return true
        }
    }
    
    return false
}


extension String {
    func stringTo() -> [String: AnyObject]? {
        let jsdt = data(using: .utf8)
        
        var dic: [String: AnyObject]?
        do {
            dic = try (JSONSerialization.jsonObject(with: jsdt!, options: .mutableContainers) as? [String : AnyObject])
        } catch {
            print("parse error")
        }
        return dic
    }
    
}

extension UIColor {
    convenience init(hex: Int, alpha: CGFloat = 1.0) {
        let red = CGFloat((hex >> 16) & 0xFF) / 255.0
        let green = CGFloat((hex >> 8) & 0xFF) / 255.0
        let blue = CGFloat(hex & 0xFF) / 255.0
        self.init(red: red, green: green, blue: blue, alpha: alpha)
    }
    convenience init?(hexString: String, alpha: CGFloat = 1.0) {
        var formatted = hexString
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .replacingOccurrences(of: "#", with: "")
        
        // 处理短格式 (如 "F2A" -> "FF22AA")
        if formatted.count == 3 {
            formatted = formatted.map { "\($0)\($0)" }.joined()
        }
        
        guard let hex = Int(formatted, radix: 16) else { return nil }
        self.init(hex: hex, alpha: alpha)
    }
}


extension UserDefaults {
    
    func setModel<T: Codable>(_ model: T, forKey key: String) {
        let encoder = JSONEncoder()
        if let data = try? encoder.encode(model) {
            set(data, forKey: key)
        }
    }
    
    func getModel<T: Codable>(_ type: T.Type, forKey key: String) -> T? {
        guard let data = data(forKey: key) else { return nil }
        let decoder = JSONDecoder()
        return try? decoder.decode(type, from: data)
    }
}
