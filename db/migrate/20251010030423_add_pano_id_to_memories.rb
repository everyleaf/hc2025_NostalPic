class AddPanoIdToMemories < ActiveRecord::Migration[8.0]
  def change
    add_column :memories, :pano_id, :string
  end
end
