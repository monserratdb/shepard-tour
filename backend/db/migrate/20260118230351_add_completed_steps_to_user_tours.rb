class AddCompletedStepsToUserTours < ActiveRecord::Migration[8.0]
  def change
    add_column :user_tours, :completed_steps, :json
  end
end
