ActiveRecord::Schema[8.1].define(version: 2026_04_08_063514) do
  create_table "books", force: :cascade do |t|
    t.string "author"
    t.integer "collection_id", null: false
    t.datetime "created_at", null: false
    t.string "name"
    t.integer "rating"
    t.integer "status"
    t.datetime "updated_at", null: false
    t.index ["collection_id"], name: "index_books_on_collection_id"
  end

  create_table "collections", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name"
    t.datetime "updated_at", null: false
    t.integer "year_created"
  end

  add_foreign_key "books", "collections"
end
