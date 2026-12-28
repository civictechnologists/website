require "spec_helper"

RSpec.describe "Membership criteria" do
  it "links to documents and bylaws sections that exist" do
    visit "/membership.html"
    expect(page).to have_css(".star-list", count: 3)

    pdfs = page.all("a[href$='.pdf']").map { |a| URI(a[:href]).path }
    expect(pdfs.size).to eq(2)
    pdfs.each { |path| expect(File).to exist(File.join(SITE_DIR, path)) }

    expect(page).to have_css("a[href='/bylaws#s7-2']")
    visit "/bylaws.html"
    expect(page).to have_css("#s7-2")
  end
end
