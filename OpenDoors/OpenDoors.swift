//
//  OpenDoors.swift
//  OpenDoors
//
//  Created by apple on 26/09/25.
//

import WidgetKit
import SwiftUI

let ALLDEVICES_INFO = "savedAllDevicesInfo"
let ALLDEVICES_EXPIRY = "alldevicesExpiry"


struct WidgetEntry: TimelineEntry {
    let date: Date
    let listData: [DoorType]
}
struct DoorType: Identifiable {
      let id = UUID()
      let doortype: String
      let icon: String
    
  }
// A provider for a widget that rarely needs to update
struct Provider: TimelineProvider {
    func placeholder(in context: Context) -> WidgetEntry {
        WidgetEntry(date: Date(), listData: [DoorType(doortype: "Remote", icon: "remote_door_open"), DoorType(doortype: "Bluetooth", icon: "bluetooth_door_open")])
    }
    
    func getSnapshot(in context: Context, completion: @escaping (WidgetEntry) -> Void) {
        let entry = WidgetEntry(date: Date(), listData: [DoorType(doortype: "Remote", icon: "remote_door_open"), DoorType(doortype: "Bluetooth", icon: "bluetooth_door_open")])
        completion(entry)
    }
    func getTimeline(in context: Context, completion: @escaping (Timeline<WidgetEntry>) -> Void) {
        let entry =  WidgetEntry(date: Date(), listData: [DoorType(doortype: "Remote", icon: "remote_door_open"), DoorType(doortype: "Bluetooth", icon: "bluetooth_door_open")])
        
        // Create a timeline with a single entry and a "never" reload policy
        let timeline = Timeline(entries: [entry], policy: .never)
        
        completion(timeline)
    }
   
}
 

struct OpenDoorsEntryView : View {
    var entry: WidgetEntry
    @Environment(\.colorScheme) var colorScheme
     @Environment(\.widgetFamily) var family
    var body: some View {
        if #available(iOS 17.0, *) {
            VStack(alignment: .leading, spacing: 4) { // Adjust spacing as needed
                Link(destination: URL(string: "aereahome://openDoors")!) {
                    HStack {
                        Image("logo")
                            .foregroundStyle(colorScheme == .dark ? .white : Color(uiColor: UIColor(red: 143/255, green: 127/255, blue: 101/255, alpha: 1.0)))
                        Text("Open Doors")
                            .font(.headline)
                            .padding(.bottom, 6)
                        
                    }
                }
                VStack(alignment: .leading, spacing: 4) {
                    // Link for the first tap target
                    Link(destination: URL(string: "aereahome://details?id=Remote")!) {
                        HStack {
                            Image("remote_door_open")
                            Text("Remote")
                            //                              .foregroundColor(.white)
                                .cornerRadius(8)
                        }
                    }
                    
                    
                    Spacer()
                    
                    // Link for the second tap target
                    Link(destination: URL(string: "aereahome://details?id=Bluetooth")!) {
                        HStack {
                            Image("bluetooth_door_open")
                            Text("Bluetooth")
                            //  .foregroundColor(.white)
                                .cornerRadius(8)
                        }
                    }
                }
            }
            
        }
        else{
            VStack(alignment: .leading, spacing: 4) { // Adjust spacing as needed
                //Link(destination: URL(string: "aereahome://openDoors")!) {
                    HStack {
                        Image("logo")
                            .foregroundStyle(colorScheme == .dark ? .white : Color(uiColor: UIColor(red: 143/255, green: 127/255, blue: 101/255, alpha: 1.0)))
                            .widgetURL(URL(string: "aereahome://openDoors"))
                        Text("Open Doors")
                            .font(.headline)
                            .padding(.bottom, 6)
                            .widgetURL(URL(string: "aereahome://openDoors"))
                            
                    }
               // }
                VStack(alignment: .leading, spacing: 4) {
                    // Link for the first tap target
                  //  Link(destination: URL(string: "aereahome://details?id=Remote")!) {
                        HStack {
                            Image("remote_door_open")
                            Text("Remote")
    //                              .foregroundColor(.white)
                                .cornerRadius(8)
                                .widgetURL(URL(string: "aereahome://details?id=Remote"))
                        }
                   // }
                   
                    
                    Spacer()
                    
                    // Link for the second tap target
                 //   Link(destination: URL(string: "aereahome://details?id=Bluetooth")!) {
                        HStack {
                            Image("bluetooth_door_open")
                            Text("Bluetooth")
                              //  .foregroundColor(.white)
                                .cornerRadius(8)
                                .widgetURL(URL(string: "aereahome://details?id=Bluetooth"))
                        }
                    //}
                }
            }
        }
    }
          
         
     /*     switch family {
               
               // Code for other widget sizes.
          case .systemSmall:
              
          case .systemMedium:
              
               case .systemLarge:
                   if #available(iOS 17.0, *) {
//                       HStack(alignment: .top) {
//                           Button(intent: SuperCharge()) {
//                               Image(systemName: "bolt.fill")
//                           }
//                       }
//                       .tint(.white)
//                       .padding()
                   }
                   // ...rest of view
              }*/
    //  }*/
//    var body: some View {
//        
//        VStack(alignment: .leading, spacing: 4) { // Adjust spacing as needed
//            //Link(destination: URL(string: "aereahome://openDoors")!) {
//                HStack {
//                    Image("logo")
//                        .foregroundStyle(colorScheme == .dark ? .white : Color(uiColor: UIColor(red: 143/255, green: 127/255, blue: 101/255, alpha: 1.0)))
//                        .widgetURL(URL(string: "aereahome://openDoors"))
//                    Text("Open Doors")
//                        .font(.headline)
//                        .padding(.bottom, 6)
//                        .widgetURL(URL(string: "aereahome://openDoors"))
//                        
//                }
//           // }
//            VStack(alignment: .leading, spacing: 4) {
//                // Link for the first tap target
//              //  Link(destination: URL(string: "aereahome://details?id=Remote")!) {
//                    HStack {
//                        Image("remote_door_open")
//                        Text("Remote")
////                              .foregroundColor(.white)
//                            .cornerRadius(8)
//                            .widgetURL(URL(string: "aereahome://details?id=Remote"))
//                    }
//               // }
//               
//                
//                Spacer()
//                
//                // Link for the second tap target
//             //   Link(destination: URL(string: "aereahome://details?id=Bluetooth")!) {
//                    HStack {
//                        Image("bluetooth_door_open")
//                        Text("Bluetooth")
//                          //  .foregroundColor(.white)
//                            .cornerRadius(8)
//                            .widgetURL(URL(string: "aereahome://details?id=Bluetooth"))
//                    }
//                //}
//            }
//        }

        
       
   /*     switch family {
             
             // Code for other widget sizes.
        case .systemSmall:
            
        case .systemMedium:
            
             case .systemLarge:
                 if #available(iOS 17.0, *) {
//                       HStack(alignment: .top) {
//                           Button(intent: SuperCharge()) {
//                               Image(systemName: "bolt.fill")
//                           }
//                       }
//                       .tint(.white)
//                       .padding()
                 }
                 // ...rest of view
            }*/
    
}

struct OpenDoors: Widget {
    let kind: String = "OpenDoors"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: Provider()) { entry in
            if #available(iOS 17.0, *) {
                OpenDoorsEntryView(entry: entry)
                    .containerBackground(.fill.tertiary, for: .widget)
            } else {
                OpenDoorsEntryView(entry: entry)
            
                    .padding()
                    .background()
            }
        }
        .configurationDisplayName("Open Doors")
        .description("Launch Door Open from the widget")
        .supportedFamilies([WidgetFamily .systemSmall])
    }
}
struct BluetoothWidget: Widget {
        let kind: String = "Bluetooth" // A unique identifier for this widget

    var body: some WidgetConfiguration {
           StaticConfiguration(kind: kind, provider: BluetoothProvider()) { entry in
               if #available(iOS 17.0, *) {
                   BluetoothEntryView(entry: entry)
                       .containerBackground(.fill.tertiary, for: .widget)
               } else {
                   BluetoothEntryView(entry: entry)
                       .padding()
                       .background()
               }
           }
           .configurationDisplayName("Bluetooth")
           .description("Quick access to the bluetooth doors")
           .supportedFamilies([.systemMedium, .systemLarge])
       }
    }
struct RemoteWidget: Widget {
        let kind: String = "Remote" // A unique identifier for this widget

    var body: some WidgetConfiguration {
           StaticConfiguration(kind: kind, provider: RemoteProvider()) { entry in
               if #available(iOS 17.0, *) {
                   RemoteEntryView(entry: entry)
                       .containerBackground(.fill.tertiary, for: .widget)
               } else {
                   RemoteEntryView(entry: entry)
                       .padding()
                       .background()
               }
           }
           .configurationDisplayName("Remote")
           .description("Quick access to the remote doors")
           .supportedFamilies([.systemMedium, .systemLarge])
       }
    }
//#Preview(as: .systemSmall) {
//    OpenDoors()
//} timeline: {
//    SimpleEntry(date: .now, emoji: "😀")
//    SimpleEntry(date: .now, emoji: "🤩")
//}

//===================================

struct DeviceListModalBase:  Codable{
    var data:[DeviceListModal]  = [DeviceListModal]()
    var msg:String
    var code:Int
}
struct DeviceListModal:  Codable, Identifiable{
    let id = UUID()
    
    var thinmoo: DeviceData
    var moreinfo: DeviceMoreInfo
}
struct TableRow: Identifiable {
      let id = UUID()
      let device: String
      
      // Add more columns as needed
  }
struct AllDeviceListBase:  Codable{
    var bluetooth_data:[DeviceListModal]  = [DeviceListModal]()
    var remote_data:[DeviceData]  = [DeviceData]()
    var msg:String = ""
    var code:Int!
    
    
}
struct DeviceMoreInfo:  Codable{
    var  proximity_setting = 0
    var device_serial_no:String = ""
    var device_name:String = ""
    var locations:String = ""
    var status = 0
}

struct RemoteDeviceListModalBase:  Codable {
    var data = [DeviceData]()
    var message:String = ""
    var code:Int!
}
struct DeviceData:  Codable, Identifiable{
    let id = UUID()
    var deviceId:Int
    var devSn:String
    var devName:String
    var deviceModelValue:Int
    var appEkey:String
    var miniEkey:String
    var devMac:String
    var communityId:Int
}

struct BluetoothProvider: TimelineProvider {
    func placeholder(in context: Context) -> BluetoothEntry {
        BluetoothEntry(date: Date(), devicedata: [])
    }
    
    func getSnapshot(in context: Context, completion: @escaping (BluetoothEntry) -> ()) {
        let entry =  BluetoothEntry(date: Date(), devicedata: [])
        completion(entry)
    }
//    func getTimeline(for configuration: ConfigurationIntent, in context: Context, completion: @escaping (Timeline<EventEntry>) -> ()) {
//        EventsLoader.fetch(filter: .all) { (result) in
//            let nextUpdate = Date().addingTimeInterval(360)
//            let entry = EventEntry(eventsFetchResult: result, date: nextUpdate, configuration: configuration)
//            let timeline = Timeline(entries: [entry], policy: .atEnd)
//            completion(timeline)
//        }
//    }
    func getTimeline(in context: Context, completion: @escaping (Timeline<BluetoothEntry>) -> Void) {
        var entries: [BluetoothEntry] = []
        let currentDate = Date()
        
            let nextUpdate = Calendar.current.date(byAdding: .minute, value: 60, to: currentDate)!
            // Fetch your API data here for each entryDate
            
            fetchWidgetData { result in
                
                switch result {
                case .success(let items):
                    entries = [BluetoothEntry(date: currentDate, devicedata: items.bluetooth_data)]
                    let timeline = Timeline(entries: entries, policy: .after(nextUpdate))
                    completion(timeline)
                case .failure(_):
                    entries = [BluetoothEntry(date: currentDate, devicedata: [])]
                    let timeline = Timeline(entries: entries, policy: .atEnd)
                    completion(timeline)
                }
                
                
               
            }
            
            
        
    }
          
       }
    /*
    func getTimeline(in context: Context, completion: @escaping (Timeline<BluetoothEntry>) -> ()) {
     /*   var entries = [BluetoothEntry(date: Date(), devicedata: [])]
        fetchWidgetData { result in
            let currentDate = Date()
            let refreshDate = Calendar.current.date(byAdding: .second, value: 10, to: currentDate)!
            switch result {
            case .success(let items):
                entries = [BluetoothEntry(date: Date(), devicedata: items.data)]
            case .failure(_):
                entries = [BluetoothEntry(date: Date(), devicedata: [])]
            }
            
            
            let timeline = Timeline(entries: entries, policy: .after(refreshDate))
            completion(timeline)
        }
        
    }
      */
       var entry = BluetoothEntry(date: Date(), devicedata: [])
        let currentDate = Date()
        let calendar = Calendar.current
        guard let oneMinuteLater = calendar.date(byAdding: .second, value: 10, to: currentDate) else {
            fatalError("Could not calculate date one minute later.")
        }
       
               fetchWidgetData { result in
                  
                   switch result {
                   case .success(let items):
                       // Create entries from fetched data
                       entry = BluetoothEntry(date: Date(), devicedata: items.bluetooth_data)
                       let timeline = Timeline(entries: [entry], policy:  .after(oneMinuteLater))
                       completion(timeline)
                      
                   case .failure(_):
                       // Handle error, potentially show a default or error state
                        entry = BluetoothEntry(date: Date(), devicedata: [])
                       let timeline = Timeline(entries: [entry], policy: .atEnd)
                       completion(timeline)
                   }
//                   let timeline = Timeline(entries: entry, policy: .atEnd)
//                                   completion(timeline)
                   
                  
                               
                  
               }
//        let timeline = Timeline(entries: [entry], policy: .after(oneMinuteLater))
//                     completion(timeline)
           }
    */
  
 /*
  func getTimeline(in context: Context, completion: @escaping (Timeline<BluetoothEntry>) -> ()) {
        // Get the shared UserDefaults instance
        var data: DeviceListModalBase!
        let sharedDefaults = UserDefaults(suiteName: "group.com.aereahomewidget")
        if let savedObjectsData = sharedDefaults?.data(forKey: "bluetooth") {
            let decoder = JSONDecoder()
            if let loadedObjects = try? decoder.decode(DeviceListModalBase.self, from: savedObjectsData) {
                data = loadedObjects
                let entry = BluetoothEntry(date: Date(), devicedata: data.data)
                let timeline = Timeline(entries: [entry], policy: .atEnd)
                completion(timeline)
            }
        }
        else{
            let entry = BluetoothEntry(date: Date(), devicedata: [])
            let timeline = Timeline(entries: [entry], policy: .atEnd)
            completion(timeline)
        }
      //  let message = sharedDefaults?.string(forKey: "shared_message") ?? "No data yet"

       
    }
*/
    
//}

struct BluetoothEntry: TimelineEntry {
    let date: Date
    let devicedata: [DeviceListModal] // Array of posts
   // let devices: [String] // Array of posts
}


struct BluetoothEntryView : View {
    var entry: BluetoothEntry
    @Environment(\.colorScheme) var colorScheme
   // @Environment(\.widgetFamily) var family
   /*
    var body: some View {
           VStack(alignment: .leading, spacing: 4) { // Adjust spacing as needed
               Text("My Table Widget")
                   .font(.headline)
                   .padding(.bottom, 5)

               ForEach(entry.devicedata) { row in
                   HStack {
                       Text(row.thinmoo.devName)
                           .font(.subheadline)
                       Spacer()
                       
                   }
               }
           }
           .padding()
       }
    */
   
    var body: some View {
        
        VStack(alignment: .leading, spacing: 4) { // Adjust spacing as needed
            Link(destination: URL(string: "aereahome://details?id=Bluetooth")!) {
                HStack {
                    Image("logo")
                        .foregroundStyle(colorScheme == .dark ? .white : Color(uiColor: UIColor(red: 143/255, green: 127/255, blue: 101/255, alpha: 1.0)))
                    Text("Bluetooth")
                        .font(.headline)
                        .padding(.bottom, 6)
                }
            }
            if entry.devicedata.isEmpty{
                VStack(alignment: .leading, spacing: 4) {
                    Text("No device found")
                        .font(.subheadline)
                        .padding(.bottom, 6)
                }
            }
            else{
                VStack(alignment: .leading, spacing: 4) {
                    
                    ForEach(entry.devicedata) { data in
                        VStack(alignment: .leading) {
                            Link(destination: URL(string: "aereahome://bluetooth?devSn=\(data.thinmoo.devSn)&devMac=\(data.thinmoo.devMac)&appEkey=\(data.thinmoo.appEkey)&deviceModelValue=\(data.thinmoo.deviceModelValue)")!) {
                                HStack {
                                    Image("bluetooth_door_open")
                                // let date = Date()
                                    Text(data.thinmoo.devName)
                                //   Text("\(date)")
//                                        .foregroundColor(.white)
                                        .cornerRadius(8)
                                }
                            }
                        }
                    }
                }
                
            }
        }
    }
    
}

          
         
     /*     switch family {
               
               // Code for other widget sizes.
          case .systemSmall:
              
          case .systemMedium:
              
               case .systemLarge:
                   if #available(iOS 17.0, *) {
//                       HStack(alignment: .top) {
//                           Button(intent: SuperCharge()) {
//                               Image(systemName: "bolt.fill")
//                           }
//                       }
//                       .tint(.white)
//                       .padding()
                   }
                   // ...rest of view
              }*/
  
func saveAllDevices(objects: AllDeviceListBase, forKey key: String) {
    var ttl = ""
    let sharedDefaults = UserDefaults(suiteName: "group.com.aereahomewidget")
    
    if let savedTTL = sharedDefaults?.data(forKey: "TTL") {
        let decoder = JSONDecoder()
        if let loadedttl = try? decoder.decode(String.self, from: savedTTL) {
            ttl = loadedttl
        }
    }
    
    let expiry = Int(ttl) ?? 3600000
   // let expiry =  10000
    let expiryInSeconds =  Int(expiry/1000)
    let expiryDate = Date().addingTimeInterval(TimeInterval(expiryInSeconds))
    
    let encoder = JSONEncoder()
    if let encoded = try? encoder.encode(objects) {
       
        // Get the shared UserDefaults instance
        guard let sharedDefaults = UserDefaults(suiteName: "group.com.aereahomewidget") else {
            // Handle error
            return
        }

        sharedDefaults.set(encoded, forKey: ALLDEVICES_INFO)
        if let encodedExpiry = try? encoder.encode(expiryDate) {
            sharedDefaults.set(encodedExpiry, forKey: ALLDEVICES_EXPIRY)
        }
    }
}

func fetchWidgetData(completion: @escaping (Result<AllDeviceListBase, Error>) -> Void) {
    
    var userId = ""
    var propertyId = ""
    var baseUrl = ""
    var accessToken = ""
    var ttl = ""
    let sharedDefaults = UserDefaults(suiteName: "group.com.aereahomewidget")
    if let savedObjectsData = sharedDefaults?.data(forKey: "baseurl") {
        let decoder = JSONDecoder()
        if let loadedbaseUrl = try? decoder.decode(String.self, from: savedObjectsData) {
            baseUrl = loadedbaseUrl
        }
    }
    if let savedObjectsData = sharedDefaults?.data(forKey: "userId") {
        let decoder = JSONDecoder()
        if let loadeduserId = try? decoder.decode(String.self, from: savedObjectsData) {
            userId = loadeduserId
        }
    }
    if let savedObjectsData = sharedDefaults?.data(forKey: "propertyId") {
        let decoder = JSONDecoder()
        if let loadedpropertyId = try? decoder.decode(String.self, from: savedObjectsData) {
            propertyId = loadedpropertyId
        }
    }
    if let savedObjectsData = sharedDefaults?.data(forKey: "accessToken") {
        let decoder = JSONDecoder()
        if let loadedaccessToken = try? decoder.decode(String.self, from: savedObjectsData) {
            accessToken = loadedaccessToken
        }
    }
   
    
    
        guard let url = URL(string: "\(baseUrl)"+"UserAllDevices") else {
            completion(.failure(URLError(.badURL)))
            return
        }
    var request = URLRequest(url: url)
    request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
    request.httpMethod = "POST"

    let parameters: [String: Any] = [
        "user_id": userId,
        "property": propertyId,
        
    ]
    var headers : [String: String]
    if accessToken != ""{
         headers = ["Accept":"application/json","Authorization": "Bearer \(accessToken)"]
    }
    else{
         headers = ["Content-Type":"application/x-www-form-urlencoded"]
    }
    request.httpBody = parameters.percentEncoded()
    request.allHTTPHeaderFields = headers
    URLSession.shared.dataTask(with: request) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }

            guard let data = data else {
                completion(.failure(URLError(.badServerResponse)))
                return
            }
//        do{
//            let result = try JSONSerialization.jsonObject(with: data, options: []) as? NSDictionary
//            let response =  try DeviceListModalBase(from: result as! [String : Any] as! Decoder)
//            completion(.success(response))
//        }
            do {
                let decodedResponse = try JSONDecoder().decode(AllDeviceListBase.self, from: data)
                
                saveAllDevices(objects: decodedResponse, forKey: ALLDEVICES_INFO)

                completion(.success(decodedResponse))
            }
            catch {
                completion(.failure(error))
            }
        }.resume()
    }
struct RemoteProvider: TimelineProvider {
    func placeholder(in context: Context) -> RemoteEntry {
        RemoteEntry(date: Date(), devicedata: [])
    }
    
    func getSnapshot(in context: Context, completion: @escaping (RemoteEntry) -> ()) {
        let entry =  RemoteEntry(date: Date(), devicedata: [])
        completion(entry)
    }
    /*
    func getTimeline(in context: Context, completion: @escaping (Timeline<RemoteEntry>) -> ()) {
        // Get the shared UserDefaults instance
        var data: RemoteDeviceListModalBase!
        let sharedDefaults = UserDefaults(suiteName: "group.com.aereahomewidget")
        if let savedObjectsData = sharedDefaults?.data(forKey: "remote") {
            let decoder = JSONDecoder()
            if let loadedObjects = try? decoder.decode(RemoteDeviceListModalBase.self, from: savedObjectsData) {
                data = loadedObjects
                let entry = RemoteEntry(date: Date(), devicedata: data.data)
                let timeline = Timeline(entries: [entry], policy: .atEnd)
                completion(timeline)
            }
        }
        else{
            let entry = RemoteEntry(date: Date(), devicedata: [])
            let timeline = Timeline(entries: [entry], policy: .atEnd)
            completion(timeline)
        }

       
    }
*/
    func getTimeline(in context: Context, completion: @escaping (Timeline<RemoteEntry>) -> Void) {
        var entries: [RemoteEntry] = []
        let currentDate = Date()
        
            let nextUpdate = Calendar.current.date(byAdding: .minute, value: 60, to: currentDate)!
            // Fetch your API data here for each entryDate
            
            fetchWidgetData { result in
                
                switch result {
                case .success(let items):
                    entries = [RemoteEntry(date: currentDate, devicedata: items.remote_data)]
                    let timeline = Timeline(entries: entries, policy: .after(nextUpdate))
                    completion(timeline)
                case .failure(_):
                    entries = [RemoteEntry(date: currentDate, devicedata: [])]
                    let timeline = Timeline(entries: entries, policy: .atEnd)
                    completion(timeline)
                }
                
                
                //                   let timeline = Timeline(entries: entries, policy: .after(refreshDate))
                //                   completion(timeline)
            }
            //
            
        
    }
    
}

struct RemoteEntry: TimelineEntry {
    let date: Date
    let devicedata: [DeviceData] // Array of devices
}


struct RemoteEntryView : View {
    var entry: RemoteEntry
    @Environment(\.colorScheme) var colorScheme
    var body: some View {
        
        VStack(alignment: .leading, spacing: 4) { // Adjust spacing as needed
            Link(destination: URL(string: "aereahome://details?id=Remote")!) {
                HStack {
                    Image("logo")
                        .foregroundStyle(colorScheme == .dark ? .white : Color(uiColor: UIColor(red: 143/255, green: 127/255, blue: 101/255, alpha: 1.0)))
                    Text("Remote")
                        .font(.headline)
                        .padding(.bottom, 6)
                }
            }
            if entry.devicedata.isEmpty{
                VStack(alignment: .leading, spacing: 4) {
                    Text("No device found")
                        .font(.subheadline)
                        .padding(.bottom, 6)
                }
            }
            else{
                VStack(alignment: .leading, spacing: 4) {
                    
                    ForEach(entry.devicedata) { data in
                        VStack(alignment: .leading) {
                            Link(destination: URL(string: "aereahome://remote?devSn=\(data.devSn)")!) {
                                HStack {
                                    Image("remote_door_open")
                                    Text(data.devName)
                                        .cornerRadius(8)
                                }
                            }
                        }
                    }
                }
                
            }
        }
    }
    
}




extension Dictionary {
    func percentEncoded() -> Data? {
        return map { key, value in
            let escapedKey = "\(key)".addingPercentEncoding(withAllowedCharacters: .urlQueryValueAllowed) ?? ""
            let escapedValue = "\(value)".addingPercentEncoding(withAllowedCharacters: .urlQueryValueAllowed) ?? ""
            return escapedKey + "=" + escapedValue
        }
        .joined(separator: "&")
        .data(using: .utf8)
    }
}

extension CharacterSet {
    static let urlQueryValueAllowed: CharacterSet = {
        let generalDelimitersToEncode = ":#[]@" // does not include "?" or "/" due to RFC 3986 - Section 3.4
        let subDelimitersToEncode = "!$&'()*+,;="

        var allowed = CharacterSet.urlQueryAllowed
        allowed.remove(charactersIn: "\(generalDelimitersToEncode)\(subDelimitersToEncode)")
        return allowed
    }()
}


