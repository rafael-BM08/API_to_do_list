class CreateLista < ActiveRecord::Migration[8.0]
  def change
    create_table :lista do |t|
      t.string :titulo
      t.text :descricao
      t.boolean :feito

      t.timestamps
    end
  end
end
