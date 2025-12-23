//
//  NetworkMonitor.swift
//  JuiResidenceUser
//
//  Created by apple on 25/09/25.
//

import Foundation
import Network

class NetworkMonitor {
    static let shared = NetworkMonitor() // Singleton instance
    let monitor = NWPathMonitor()
    private var isConnected = false
    private let queue = DispatchQueue(label: "NetworkMonitor")

    var isNetworkConnected: Bool {
        return isConnected
    }

    private init() {
        startMonitoring()
    }

    func startMonitoring() {
        monitor.pathUpdateHandler = { [weak self] path in
            guard let self = self else { return }
            if path.status == .satisfied {
                self.isConnected = true
               // print("Network connected")
                // You can post a notification here or trigger a delegate method
            } else {
                self.isConnected = false
               // print("Network disconnected")
                // You can post a notification here or trigger a delegate method
            }
        }
        monitor.start(queue: queue)
    }

    func stopMonitoring() {
        monitor.cancel()
    }
}
