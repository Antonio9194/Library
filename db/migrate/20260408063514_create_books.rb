class CreateBooks < ActiveRecord::Migration[8.1]
  def change
    create_table :books do |t|
      t.string :name
      t.string :author
      t.integer :status
      t.integer :rating
      t.references :collection, null: false, foreign_key: true

      t.timestamps
    end
  end
end
