require 'rails_helper'

RSpec.describe "screen_time_trackers/edit", type: :view do
  let(:screen_time_tracker) {
    ScreenTimeTracker.create!(
      app_name: "MyString",
      duration: "MyString",
      category: "MyString",
      date: "MyString"
    )
  }

  before(:each) do
    assign(:screen_time_tracker, screen_time_tracker)
  end

  it "renders the edit screen_time_tracker form" do
    render

    assert_select "form[action=?][method=?]", screen_time_tracker_path(screen_time_tracker), "post" do

      assert_select "input[name=?]", "screen_time_tracker[app_name]"

      assert_select "input[name=?]", "screen_time_tracker[duration]"

      assert_select "input[name=?]", "screen_time_tracker[category]"

      assert_select "input[name=?]", "screen_time_tracker[date]"
    end
  end
end
