//
//  OpenDoorsBundle.swift
//  OpenDoors
//
//  Created by apple on 26/09/25.
//

import WidgetKit
import SwiftUI

@main
struct OpenDoorsBundle: WidgetBundle {
    var body: some Widget {
       
        OpenDoors()
        BluetoothWidget()
        RemoteWidget()
    }
}

//struct MyTableWidget: Widget {
//    let kind: String = "MyTableWidget"
//
//    @available(iOSApplicationExtension 17.0, *)
//    var body: some WidgetConfiguration {
//        StaticConfiguration(kind: kind, provider: Provider()) { entry in
//            OpenDoorsEntryView(entry: entry)
//                .containerBackground(.white.tertiary, for: .widget)
//        }
//        .configurationDisplayName("Open Doors")
//        .description("Launch Door Open from the widget")
//        .supportedFamilies([.systemSmall])
//       // .supportedFamilies([.systemSmall, .systemMedium, .systemLarge]) // Choose appropriate sizes
//    }
//}
