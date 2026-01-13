//
//  NetworkManager.swift
//  ToDoListForEffectiveMobile
//
//  Created by Stanislav on 07.01.2026.
//

import Foundation
import UIKit

protocol INetworkManager: AnyObject {
	func loadData<T: Decodable>(type: T.Type) async throws -> T
}

final class NetworkManager {
	
	private enum HttpMethod: String {
		case get = "GET"
	}

	enum CustomError: Error {
		case someError
	}
	
	private enum Endpoint: String {
		case https = "https"
		case host = "dummyjson.com"
		case path = "/todos"
	}

	private let session = URLSession(configuration: .default)
}

extension NetworkManager: INetworkManager {
	
	func loadData<T: Decodable>(type: T.Type) async throws -> T {
		
		var components = URLComponents()
		components.scheme = Endpoint.https.rawValue
		components.host = Endpoint.host.rawValue
		components.path = Endpoint.path.rawValue

		guard let url = URL(string: components.string ?? "" ) else { throw CustomError.someError }
		
		var request = URLRequest(url: url)
		request.httpMethod = HttpMethod.get.rawValue

		let (data, _) = try await session.data(for: request)
		
		do {
			let result = try JSONDecoder().decode(type, from: data)
			return result
		} catch {
			throw CustomError.someError
		}
	}
}

