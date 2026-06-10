# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
Screen_Time_Tracker.create!([
  {
    app_names: "Facebook",
    duration: "60",
    category: "Entertainment",
    date: "2026-04-03"

  }, 
  {
    app_names: "YouTube",
    duration: "50",
    category: "Entertainment",
    date: "2026-04-03"

  },
  {
    app_names: "WhatsApp",
    duration: "30",
    category: "Entertainment",
    date: "2026-04-03"

  },
  {
    app_names: "TikTok",
    duration: "40",
    category: "Entertainment",
    date: "2026-04-03"

  }
])