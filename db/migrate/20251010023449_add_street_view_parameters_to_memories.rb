class AddStreetViewParametersToMemories < ActiveRecord::Migration[8.0]
  def change
    add_column :memories, :heading, :decimal
    add_column :memories, :pitch, :decimal
    add_column :memories, :fov, :decimal
  end
end
