require 'rails_helper'

RSpec.describe "screen_time_trackers/index", type: :view do
  before(:each) do
    assign(:screen_time_trackers, [
      ScreenTimeTracker.create!(
        app_name: "App Name",
        duration: "Duration",
        category: "Category",
        date: "Date"
      ),
      ScreenTimeTracker.create!(
        app_name: "App Name",
        duration: "Duration",
        category: "Category",
        date: "Date"
      )
    ])
  end

  it "renders a list of screen_time_trackers" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new("App Name".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Duration".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Category".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Date".to_s), count: 2
  end
end
