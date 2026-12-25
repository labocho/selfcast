class CreateChannels < ActiveRecord::Migration[4.2]
  def change
    create_table :channels do |t|
      t.string :title, null: false
      t.text :description
      t.string :image

      t.timestamps
    end
  end
end
