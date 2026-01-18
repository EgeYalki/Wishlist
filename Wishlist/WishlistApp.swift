//
//  WishlistApp.swift
//  Wishlist
//
//  Created by Ege Yalki on 13.01.2026.
//

import SwiftUI
import SwiftData

@main
struct WishlistApp: App { //App, uygulama ilk açıldığında ios burdan başlar
    var body: some Scene { // scene, Bu uygulama hangi sahneleri (pencereleri) oluşturacak?
        WindowGroup { //WindowGroup,Uygulama açıldığında ekranda gösterilecek ilk View hangisi?,iphonda tek pencere ilk ekran Contentview olur uygulama açıldı --> WindowGroup --> ContentView
            ContentView()
                .modelContainer(for: Wish.self) //SwiftData veritabanını kurar,@Environment yukarıdan aşağı akar,ModelContext oluşturur.
        }         //kalıcı bir veritabanı (SQLite dosyası)
    }
}


/*
 .modelContainer(for: Wish.self) satırı, Swift Data’nın kalıcılık (persisted storage) altyapısını uygulamanızda etkinleştirir. Bunun sağladığı başlıca yararlar:

 1. Verileri kalıcı saklama (uygulama kapanınca da kaybolmaz)
 • Wish nesnelerini diske yazıp tekrar okuyabilirsiniz.
 • Örneğin bir dilek (wish) eklediğinizde, uygulamayı kapatıp açınca da listede durur.

 2. Kolay CRUD (Create-Read-Update-Delete) işlemleri
 • @Environment(\.modelContext) üzerinden bir ModelContext alırsınız.
 • Bu context ile ekleme, silme, güncelleme ve sorgulama işlemleri çok basit hale gelir:
 
 
 3. SwiftUI ile doğal entegrasyon ve reaktif güncellemeler
 • @Query ya da Observable yapılarla beraber, verideki değişiklikler otomatik olarak arayüze yansır.
 • Örneğin bir List içinde Wish öğelerini gösterirken, yeni bir öğe eklendiğinde liste anında güncellenir.

 4. Otomatik şema yönetimi ve güvenli tip sistemi
 • @Model ile işaretlenen Wish sınıfınızın özellikleri (ör. title) Swift Data şemasına dahil edilir.
 • Tip güvenliği sayesinde yanlış alan erişimleri derleme zamanında yakalanır.

 5. Basit kurulum, genişleyebilir yapı
 • Tek satırla (sizin yaptığınız gibi) temel kurulum yapılır.
 • İhtiyaç olursa birden fazla model ekleyebilir, özel depolama konumu/konfigürasyon belirleyebilirsiniz:.modelContainer(for: [Wish.self, AnotherModel.self])
 
 
 6. Test ve geliştirme kolaylığı
 • Varsayılan olarak uygulama için uygun bir kalıcı depo oluşturur.
 • İsterseniz testlerde geçici (in-memory) konteyner kullanarak hızlı ve izole testler yazabilirsiniz.

 Kısacası, bu satır olmadan Swift Data çalışmaz; bu, veritabanını ayağa kaldıran ve Wish modelini o veritabanına “tanıtan” anahtar adımdır. Böylece verilerinizi kolayca ve güvenle saklayıp yönetebilirsiniz.
 */




/*
 
 @MainActor @preconcurrency
 func modelContainer(
     for modelType: any PersistentModel.Type,
     inMemory: Bool = false,
     isAutosaveEnabled: Bool = true,
     isUndoEnabled: Bool = false,
     onSetup: @escaping (Result<ModelContainer, any Error>) -> Void = { _ in }
 ) -> some View
 
 
 
 Parametrelerin anlamı (kalıcılıkla ilişkisi açısından):
 • for modelType: any PersistentModel.Type: Hangi model(ler)in kalıcı olarak yönetileceğini belirtir. Örn: Wish.self.
 • inMemory: Bool = false: true olursa kalıcılık “geçici” olur (sadece bellekte; uygulama kapanınca silinir). Varsayılan false olduğundan disk üzerinde kalıcıdır.
 • isAutosaveEnabled: Bool = true: Context değişikliklerinin otomatik kaydedilmesini sağlar. Kalıcılık kolaylaşır, ama manuel kontrol isterseniz kapatabilirsiniz.
 • isUndoEnabled: Bool = false: Geri alma (undo) desteği, kalıcılıktan ziyade düzenleme deneyimiyle ilgilidir.
 • onSetup: Konteyner kurulum sonucu (başarılı/hatayla) size bildirilir; özel hata yönetimi veya özel konfigürasyonlar için kullanışlıdır.

 Örnek akış:
 1. @Model class Wish { ... } ile modelinizi tanımlarsınız.
 2. Kök view’da .modelContainer(for: Wish.self) eklersiniz (kalıcı depoyu ayağa kaldırır).
 3. Alt view’larda:
 • @Environment(\.modelContext) var context ile context alırsınız.
 • context.insert(...), context.delete(...), try context.save() veya @Query var wishes: [Wish] ile veriyi yönetirsiniz.
 */

//RAM (bellek): Uygulama çalışırken kullandığın geçici alan. Uygulama kapanınca RAM’deki her şey silinir.
