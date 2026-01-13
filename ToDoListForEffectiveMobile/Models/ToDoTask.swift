//
//  ToDoTask.swift
//  ToDoListForEffectiveMobile
//
//  Created by Stanislav on 07.01.2026.
//

struct ToDoTask: Decodable {
	
	let id: Int
	let todo: String
	let completed: Bool
	let userId: Int
	let uuid: String?
	let title: String?
	let date: String?
}

struct ToDoS: Decodable {
	let todos: [ToDoTask]
}
