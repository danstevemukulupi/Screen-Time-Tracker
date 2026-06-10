require 'rails_helper'

RSpec.describe "screen_time_trackers/new", type: :view do
  before(:each) do
    assign(:screen_time_tracker, ScreenTimeTracker.new(
      app_name: "MyString",
      duration: "MyString",
      category: "MyString",
      date: "MyString"
    ))
  end

  it "renders new screen_time_tracker form" do
    render

    assert_select "form[action=?][method=?]", screen_time_trackers_path, "post" do

      assert_select "input[name=?]", "screen_time_tracker[app_name]"

      assert_select "input[name=?]", "screen_time_tracker[duration]"

      assert_select "input[name=?]", "screen_time_tracker[category]"

      assert_select "input[name=?]", "screen_time_tracker[date]"
    end
  end
end
