//
//  ContentView.swift
//  Wishlist
//
//  Created by Ege Yalki on 13.01.2026.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @State private var title: String = ""
    @State private var isAlertShowing: Bool = false
    @Environment(\.modelContext) private var modelContext // modelContainer içinden çıkan modelContexi burdaki swiftUI'a aktarır modelContainer, ve environmet bunu enjekte eder. “Uygulamanın environment’ına konmuş olan ModelContext’i bana ver” demektir kısacası burası.
    @Query private var wishes: [Wish] //@Query, SwiftData’daki verileri ModelContext üzerinden otomatik olarak çeken ve değiştikçe UI’yi güncelleyen bir property wrapper’dır. Environment’taki ModelContext’i kullanarak veritabanındaki tüm Wish kayıtlarını getir
    var body: some View {
        NavigationStack{
            List{
                ForEach(wishes) { wish in
                    Text(wish.title)
                        .font(.title.weight(.light))
                        .padding(.vertical, 2)
                        .swipeActions{
                            Button("Delete", role: .destructive){
                                modelContext.delete(wish)
                            }
                        }
                }
            }
            .navigationTitle("WishList")
            .toolbar{
                ToolbarItem(placement: .topBarTrailing){
                    Button{
                        isAlertShowing.toggle()
                    } label:{
                        Image(systemName: "plus")
                            .imageScale(.large)
                        
                    }
                }
                if wishes.isEmpty != true {
                    ToolbarItem(placement: .bottomBar){
                        Text("\(wishes.count) wish\(wishes.count > 1 ? "es" : "")")
                    }
                }
                
            }
            .alert("Create a new wish", isPresented: $isAlertShowing){
                TextField("Enter a wish", text: $title)
                
                Button{
                    modelContext.insert(Wish(title: title))
                    title = ""
                }label:{
                    Text("save")
                }
            }
            
            .overlay{// overlay: mevcut view’un ÜZERİNE UI ekler (empty state gibi)

                if wishes.isEmpty {
                    ContentUnavailableView("My Wishlist", systemImage: "heart.circle",
                description: Text("No wishes to get, add one to get started."))
                        
                }
            }
        }
    }
}

#Preview("List with sample Data") {
    let container = try! ModelContainer(for: Wish.self, configurations: ModelConfiguration(isStoredInMemoryOnly: true))
    
    container.mainContext.insert(Wish(title: "A new bike"))
    container.mainContext.insert(Wish(title: "buy a new Macbook"))
    container.mainContext.insert(Wish(title: "buy a new iphone"))
    container.mainContext.insert(Wish(title: "Travel to Europe"))
    container.mainContext.insert(Wish(title: "Make a positive impact"))
    
    
    
    return ContentView()
        .modelContainer(container)
}


#Preview {
    ContentView()
        .modelContainer(for: Wish.self, inMemory: true) //Preview, gerçek uygulamadan tamamen bağımsızdır. SwiftData kullanan bir View, Preview’da mutlaka kendi modelContainer’ını almalıdır.
            // Preview için geçici (in-memory) SwiftData konteyneri.
            // Gerçek App çalışmaz, bu yüzden ModelContext’i manuel veriyoruz.
            // Veriler RAM’de tutulur, preview kapanınca silinir.
}

//Gerçek uygulama (WishlistApp): .modelContainer(for: Wish.self) → kalıcı bir SQLite veritabanı kurar.

/*
 App kısmında .modelContainer(for: Wish.self) ile kalıcı SQLite veritabanı kurulur.
 Veriler insert + save ile diske yazılır, ama UI’de görünmesi için RAM’e kopyalanır.
 ContentView, Environment üzerinden ModelContext’e bağlanır ve @Query ile bu verileri çeker.
 ForEach, her Wish kaydını tek tek wish olarak adlandırır ve UI’de gösterir.
 Preview’da ise veriler sadece RAM’de tutulur (in-memory), SQLite’e yazılmaz.
 Bu yüzden Preview kapanınca veriler kaybolur, ama App’te veriler diskte kalıcıdır.
 */

