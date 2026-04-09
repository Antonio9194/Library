Collection.destroy_all
Book.destroy_all

collections = Collection.create!([
  { name: "Action", year_created: 2026 },
  { name: "Thriller", year_created: 2026 },
  { name: "Fiction", year_created: 2026 }
])

collections.each do |collection|
  case collection.name

  when "Action"
    Book.create!([
      { name: "The Bourne Identity", author: "Robert Ludlum", status: "read", rating: 5, collection: collection },
      { name: "Die Hard", author: "Roderick Thorp", status: "unread", rating: 4, collection: collection },
      { name: "First Blood", author: "David Morrell", status: "unread", rating: 4, collection: collection },
      { name: "The Hunger Games", author: "Suzanne Collins", status: "read", rating: 5, collection: collection },
      { name: "Ready Player One", author: "Ernest Cline", status: "unread", rating: 3, collection: collection }
    ])

  when "Thriller"
    Book.create!([
      { name: "The Girl with the Dragon Tattoo", author: "Stieg Larsson", status: "read", rating: 5, collection: collection },
      { name: "Gone Girl", author: "Gillian Flynn", status: "unread", rating: 4, collection: collection },
      { name: "The Da Vinci Code", author: "Dan Brown", status: "read", rating: 4, collection: collection },
      { name: "The Silent Patient", author: "Alex Michaelides", status: "unread", rating: 4, collection: collection },
      { name: "Shutter Island", author: "Dennis Lehane", status: "read", rating: 5, collection: collection }
    ])

  when "Fiction"
    Book.create!([
      { name: "To Kill a Mockingbird", author: "Harper Lee", status: "read", rating: 5, collection: collection },
      { name: "1984", author: "George Orwell", status: "read", rating: 5, collection: collection },
      { name: "The Great Gatsby", author: "F. Scott Fitzgerald", status: "unread", rating: 4, collection: collection },
      { name: "The Catcher in the Rye", author: "J.D. Salinger", status: "unread", rating: 3, collection: collection },
      { name: "Brave New World", author: "Aldous Huxley", status: "reading", rating: 5, collection: collection }
    ])

  end
end
