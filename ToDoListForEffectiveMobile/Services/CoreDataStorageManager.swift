//
//  CoreDataStorageManager.swift
//  ToDoListForEffectiveMobile
//
//  Created by Stanislav on 13.01.2026.
//

import Foundation
import CoreData

protocol ICoreDataStorageManager: AnyObject {
	
	func loadTask() -> [ToDoTaskItem]
	func loadTaskNew(toDoTaskItem: [ToDoTaskItem]) -> [ToDoTask]
	func saveTask(task: ToDoTask)
	func deleteTask(uuid: String)
}

final class CoreDataStorageManager {
	
	let mainContext: NSManagedObjectContext
	
	init(mainContext: NSManagedObjectContext) {
		self.mainContext = mainContext
	}
	
	private func saveContext() {
		try? mainContext.save()
	}
}

extension CoreDataStorageManager: ICoreDataStorageManager {
	
	func loadTask() -> [ToDoTaskItem]{
		do {
			let request: NSFetchRequest<ToDoTaskItem> = ToDoTaskItem.fetchRequest()
			return try self.mainContext.fetch(request)
		} catch {
			return []
		}
	}
	
	func loadTaskNew(toDoTaskItem: [ToDoTaskItem]) -> [ToDoTask]{
//		let dateFormatter = DateFormatter()
//		dateFormatter.dateFormat = "dd/MM/yyyy"
//		let formattedDateString = dateFormatter.string(from: Date())
		
		var arr = [ToDoTask]()
		for task in toDoTaskItem {
			let newTask = ToDoTask(id: Int(task.id), todo: task.todo ?? "", completed: task.completed, userId: Int(task.userId), uuid: task.uuid ?? "", title: task.title, date: task.date)
			arr.append(newTask)
		}
		return arr
	}
	
	func saveTask(task: ToDoTask) {
		var counter = 0
		
		for i in loadTask() {
			if i.uuid == task.uuid {
				counter += 1
			}
		}
		if counter == 0 {
			let newTask = ToDoTaskItem(context: self.mainContext)
			newTask.id = Int64(task.id)
			newTask.todo = task.todo
			newTask.completed = task.completed
			newTask.userId = Int64(task.userId)
			if task.date == nil {
				newTask.date = "Нет даты"
			} else {
				newTask.date = task.date
			}
			if task.title == nil {
				newTask.title = task.userId.description
			} else {
				newTask.title = task.title
			}
				if task.uuid != nil {
				newTask.uuid = task.uuid
			} else {
				newTask.uuid = UUID().uuidString
			}
			saveContext()
		}
	}
	
	//	func saveFilm(film: Film) {
	//		var couter = 0
	//		for i in loadFilms() {
	//			if i.kinopoiskId == Int64(film.kinopoiskId) {
	//				couter += 1
	//			} else {
	//			}
	//		}
	//		if couter == 0 {
	//			let newFilm = FilmItem(context: self.mainContext)
	//			newFilm.kinopoiskId = Int64(film.kinopoiskId)
	//			newFilm.nameRu = film.nameRu
	//			if film.nameOriginal != nil {
	//				newFilm.nameOriginal = film.nameOriginal
	//			} else {
	//				newFilm.nameOriginal = film.nameEn
	//			}
	//			newFilm.year = Int64(film.year)
	//			newFilm.ratingImdb = film.ratingImdb ?? 0
	//			newFilm.posterUrl = film.posterUrl
	//			if film.ratingAgeLimits != nil {
	//				newFilm.ratingAgeLimits = film.ratingAgeLimits
	//			} else {
	//				newFilm.ratingAgeLimits = ""
	//			}
	//			if film.description != nil {
	//				newFilm.descriptionFilm = film.description
	//			} else {
	//				newFilm.descriptionFilm = ""
	//			}
	//			for genre in film.genres {
	//				let newGenre = GenresFilm(context: self.mainContext)
	//				newGenre.filmItem = newFilm
	//				newGenre.genre = genre.genre
	//			}
	//			for country in film.countries {
	//				let newCountry = CountriesFilm(context: self.mainContext)
	//				newCountry.filmItem = newFilm
	//				newCountry.country = country.country
	//			}
	//			saveContext()
	//		}
	//	}
	//
	func deleteTask(uuid: String) {
		let tasks = loadTask()
		for task in tasks {
			if task.uuid == uuid {
				mainContext.delete(task)
			}
		}
		saveContext()
	}
}

