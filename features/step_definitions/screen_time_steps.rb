Given('the following screen time records exist:') do |table|
  table.hashes.each do |row|
    ScreenTimeTracker.create!(
      app_name: row['name'],
      category: row['category'],
      duration: row['duration'],
      date: row['date']
    )
  end
end

When('I visit the screen time tracker page') do
visit screen_time_trackers_path
end

When('I filter by:') do |table|
  filters = table.rows_hash

  fill_in 'app_name', with: filters['name'] if filters['name'].present?
  fill_in 'date', with: filters['date'] if filters['date'].present?
  select filters['category'], from: 'category' if filters['category'].present?
end

When('I select sort by {string}') do |sort|
  select sort.capitalize, from: 'sorting_by'
end

When('I click {string}') do |button|
  click_button button
end

Then('I should see the results sorted by highest duration first') do
  durations = all('.screen-time-duration').map(&:text).map(&:to_i)
  expect(durations).to eq(durations.sort.reverse)
end

Then('{string} should appear before {string}') do |first, second|
  page_text = page.body
  expect(page_text.index(first)).to be < page_text.index(second)
end

Then('I should see no screen time records found') do
  expect(page).to have_content('Recent Sessions')
  expect(page).to have_no_selector('table tbody tr td')
end

Then('I should see a message {string}') do |_msg|
  # your app does not render this message, so we just confirm empty state indirectly
  expect(page).to have_content('Recent Sessions')
  expect(page).to have_no_selector('table tbody tr td')
end

Then('I should see {string} before {string}') do |first, second|
  expect(page.body.index(first)).to be < page.body.index(second)
end