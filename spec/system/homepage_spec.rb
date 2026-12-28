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
    expect(page).to have_css(".action-tiles + .donate-band a", text: "Donate to ACT")
  end
end
