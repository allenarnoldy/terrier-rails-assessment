class CreateTechnician < ActiveRecord::Migration[8.1]
  def change
    create_table :technicians do |t|
      t.string :name

      t.timestamps
    end
  end
end
