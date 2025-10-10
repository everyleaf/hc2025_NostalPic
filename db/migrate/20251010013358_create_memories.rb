class CreateMemories < ActiveRecord::Migration[8.0]
  def change
    create_table :memories do |t|
      t.string :title
      t.decimal :latitude
      t.decimal :longitude
      t.integer :year
      t.integer :month
      t.string :image_url
      t.text :description

      t.timestamps
    end
  end
end
