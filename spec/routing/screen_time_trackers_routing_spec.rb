require "rails_helper"

RSpec.describe ScreenTimeTrackersController, type: :routing do
  describe "routing" do
    it "routes to #index" do
      expect(get: "/screen_time_trackers").to route_to("screen_time_trackers#index")
    end

    it "routes to #new" do
      expect(get: "/screen_time_trackers/new").to route_to("screen_time_trackers#new")
    end

    it "routes to #show" do
      expect(get: "/screen_time_trackers/1").to route_to("screen_time_trackers#show", id: "1")
    end

    it "routes to #edit" do
      expect(get: "/screen_time_trackers/1/edit").to route_to("screen_time_trackers#edit", id: "1")
    end


    it "routes to #create" do
      expect(post: "/screen_time_trackers").to route_to("screen_time_trackers#create")
    end

    it "routes to #update via PUT" do
      expect(put: "/screen_time_trackers/1").to route_to("screen_time_trackers#update", id: "1")
    end

    it "routes to #update via PATCH" do
      expect(patch: "/screen_time_trackers/1").to route_to("screen_time_trackers#update", id: "1")
    end

    it "routes to #destroy" do
      expect(delete: "/screen_time_trackers/1").to route_to("screen_time_trackers#destroy", id: "1")
    end
  end
end
