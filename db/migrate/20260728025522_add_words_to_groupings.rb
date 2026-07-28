class AddWordsToGroupings < ActiveRecord::Migration[8.1]
  def change
    add_column :groupings, :words, :json
  end
end
