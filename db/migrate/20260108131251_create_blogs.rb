class CreateBlogs < ActiveRecord::Migration[7.1]
  def change
    create_table :blogs do |t|
      t.string :title, null: false
      t.text :body, null: false

      t.references :user, null: false, foreign_key: true
      t.references :organization, null: false, foreign_key: true

      t.boolean :editable, default: true, null: false
      t.boolean :deletable, default: true, null: false

      t.timestamps
    end
  end
end
