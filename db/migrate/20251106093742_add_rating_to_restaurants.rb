class AddRatingToRestaurants < ActiveRecord::Migration[7.0]
  def change
    # add_column :tabela, :nome_da_coluna, :tipo_da_coluna, ...options
    add_column :restaurants, :rating, :integer, default: 0, null: false
  end
end
