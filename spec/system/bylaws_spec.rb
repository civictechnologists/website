require "spec_helper"

RSpec.describe "Bylaws" do
  # The test server does not resolve extensionless URLs the way GitHub Pages does.
  before { visit "/bylaws.html" }

  it "shows the current text by default" do
    expect(page).to have_css("#s4-2", text: "prior to December 1 of each year")
    expect(page).to have_no_content("July 1")
    expect(page).to have_css("#s8-7", text: /\A8\.7\./)
  end

  it "shows and hides the redline with the toggle" do
    check "Show changes from the 2024 bylaws"
    expect(page).to have_css("#s4-2 del", text: "July 1")
    expect(page).to have_css("#s4-2 ins", text: "December 1")

    uncheck "Show changes from the 2024 bylaws"
    expect(page).to have_no_content("July 1")
  end

  it "links to signed PDFs that exist" do
    links = page.all("a[href$='.pdf']").map { |a| URI(a[:href]).path }

    expect(links.size).to eq(2)
    links.each { |path| expect(File.binread(File.join(SITE_DIR, path), 5)).to eq("%PDF-") }
  end
end
