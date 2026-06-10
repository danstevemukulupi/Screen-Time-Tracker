require 'rails_helper'

RSpec.describe "screen_time_trackers/show", type: :view do
  before(:each) do
    assign(:screen_time_tracker, ScreenTimeTracker.create!(
      app_name: "App Name",
      duration: "Duration",
      category: "Category",
      date: "Date"
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(/App Name/)
    expect(rendered).to match(/Duration/)
    expect(rendered).to match(/Category/)
    expect(rendered).to match(/Date/)
  end
end
