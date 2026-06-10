class  ScreenTimeTracker < ActiveRecord:: Base
  validates :app_name, presence: true
  validates :duration, presence: true
  validates :category, presence: true
  validates :date, presence: true

end 