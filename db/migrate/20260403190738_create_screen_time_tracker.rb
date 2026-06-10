class CreateScreenTimeTracker < ActiveRecord::Migration[7.1]
  def change
    create_table :screen_time_trackers do |t|
      t.string 'app_name'
      t.integer 'duration'
      t.string 'category'
      t.date 'date'

      t.timestamps
    end
  end
end
