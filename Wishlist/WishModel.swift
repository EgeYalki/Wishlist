//
//  WishModel.swift
//  Wishlist
//
//  Created by Ege Yalki on 15.01.2026.
//

import Foundation
import SwiftData


@Model //@Model, bir sınıfı SwiftData’nın yöneteceği “kalıcı veri modeli” haline getirir., veri tabanına yazılmasını sağlar.
class Wish {
    var title: String

    
    init(title: String) {
        self.title = title
    }
}

