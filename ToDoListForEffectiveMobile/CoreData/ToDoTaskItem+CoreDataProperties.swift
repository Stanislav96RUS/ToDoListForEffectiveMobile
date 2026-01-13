//
//  ToDoTaskItem+CoreDataProperties.swift
//  ToDoListForEffectiveMobile
//
//  Created by Stanislav on 13.01.2026.
//
//

public import Foundation
public import CoreData


public typealias ToDoTaskItemCoreDataPropertiesSet = NSSet

extension ToDoTaskItem {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<ToDoTaskItem> {
        return NSFetchRequest<ToDoTaskItem>(entityName: "ToDoTaskItem")
    }

    @NSManaged public var completed: Bool
    @NSManaged public var id: Int64
    @NSManaged public var todo: String?
    @NSManaged public var userId: Int64
    @NSManaged public var uuid: String?
    @NSManaged public var title: String?
    @NSManaged public var date: String?

}

extension ToDoTaskItem : Identifiable {

}
