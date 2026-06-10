require 'rails_helper'

RSpec.describe ScreenTimeTracker, type: :model do
  describe 'validations' do
    it 'is valid with valid attributes' do
      record = ScreenTimeTracker.new(
        app_name: "YouTube",
        category: "Video",
        duration: 50,
        date: Date.today
      )
      expect(record).to be_valid
    end

    it 'is invalid without a name' do
      record = ScreenTimeTracker.new(
        app_name: nil,
        category: "Video",
        duration: 50,
        date: Date.today
      )
      expect(record).not_to be_valid
    end
  end

  describe '.sorted_by_duration' do
    it 'orders records by highest duration first' do
      low = ScreenTimeTracker.create!(app_name: "A", category: "App", duration: 30, date: Date.today)
      high = ScreenTimeTracker.create!(app_name: "B", category: "App", duration: 120, date: Date.today)

      expect(ScreenTimeTracker.order(duration: :desc)).to eq([high, low])
    end
  end

  describe '.sorted_by_date' do
    it 'orders records by most recent date first' do
      old = ScreenTimeTracker.create!(app_name: "A", category: "App", duration: 50, date: Date.yesterday)
      new = ScreenTimeTracker.create!(app_name: "B", category: "App", duration: 50, date: Date.today)

      expect(ScreenTimeTracker.order(date: :desc)).to eq([new, old])
    end
  end
end