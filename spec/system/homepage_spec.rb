require "spec_helper"

RSpec.describe "Homepage" do
  it "loads and shows the org name and member list" do
    visit "/"

    expect(page).to have_content("Alliance of Civic Technologists")
    expect(page).to have_content("Our Member Organizations")
  end

  it "shows the four action buttons, with donate below them" do
    visit "/"

    titles = page.all(".action-tile .action-title").map(&:text)
    expect(titles).to eq(["Membership criteria", "Apply for membership", "Form a new organization", "Join our mailing list"])
    expect(page).to have_css(".action-tiles + #donate", text: "hello@civictechnologists.org")
  end

  it "sends the menu's Donate link to the donate box, which gives a way to donate" do
    visit "/"
    within("nav") { click_link "Donate" }
    expect(page).to have_css("#donate:target")

    click_button "Copy email address"
    expect(page).to have_button(text: /Copied!|hello@civictechnologists\.org/)
  end

  it "gives the stylesheet and script a new URL on each build, so old copies are not reused" do
    visit "/"
    expect(page).to have_css("link[href*='main.css?v=']", visible: :all)
    expect(page).to have_css("script[src*='main.js?v=']", visible: :all)
    expect(page).to have_css(".action-tile", style: { "display" => "grid" }, minimum: 4)
  end
end
