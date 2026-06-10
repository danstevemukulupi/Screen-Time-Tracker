require 'rails_helper'

RSpec.describe ScreenTimeTrackersController, type: :controller do

  let!(:youtube) do
    ScreenTimeTracker.create!(
      app_name: "YouTube",
      category: "Video",
      duration: 50,
      date: Date.today
    )
  end

  let!(:chrome) do
    ScreenTimeTracker.create!(
      app_name: "Chrome",
      category: "Browser",
      duration: 40,
      date: Date.today
    )
  end

  describe "GET index with sorting by duration" do
    it "returns records sorted by duration descending" do
      get :index, params: { sort: "duration" }

      expect(assigns(:screen_time_trackers).first.app_name).to eq("YouTube")
    end
  end

  describe "GET index with sorting by date" do
  it "returns records sorted by date descending" do
    get :index, params: { sort: "date" }

    result = assigns(:screen_time_trackers).map(&:app_name)

    expect(result).to eq(["YouTube", "Chrome"])
  end
end

 
  describe "GET index with filtering (sad path)" do
    it "returns empty when no matching records exist" do
      get :index, params: {
        app_name: "TikTok",
        category: "Social",
        date: "2026-05-01",
        sort: "date"
      }

      expect(assigns(:screen_time_trackers)).to be_empty
    end
  end
end