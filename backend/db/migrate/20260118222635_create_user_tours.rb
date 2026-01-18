class CreateUserTours < ActiveRecord::Migration[8.0]
  def change
    create_table :user_tours do |t|
      t.string :title
      t.json :steps
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
