class RemoveWordColumnsFromGroupings < ActiveRecord::Migration[8.1]
  def change
    remove_column :groupings, :word_1, :string
    remove_column :groupings, :word_2, :string
    remove_column :groupings, :word_3, :string
    remove_column :groupings, :word_4, :string
  end
end
