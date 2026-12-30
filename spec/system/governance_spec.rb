require "spec_helper"
require "yaml"
require "date"

RSpec.describe "Governance" do
  data = YAML.safe_load_file(File.join(ROOT_DIR, "_data/governance.yml"), permitted_classes: [Date])

  it "lists every document and resolution" do
    visit "/governance.html"
    rows = page.all(".governance-table tbody tr").size
    expect(rows).to eq(data.values.sum(&:size))
  end

  it "links only to PDFs that exist, and links every posted PDF" do
    # The Code of Conduct PDF is linked from its own page instead of the table.
    linked = ["/governance.html", "/code-of-conduct.html"].flat_map do |path|
      visit path
      page.all("a[href$='.pdf']").map { |a| File.basename(URI(a[:href]).path) }
    end
    posted = Dir.children(File.join(SITE_DIR, "assets/documents/governance"))
    expect(linked.sort).to eq(posted.sort)
  end

  it "links to every governance section from the about page" do
    visit "/about.html"
    %w[/bylaws /meetings /governance#documents /governance#resolutions /governance#membership /code-of-conduct].each do |path|
      expect(page).to have_css("#governance + .action-tiles a[href='#{path}']")
    end
    images = page.all("#governance + .action-tiles img").map { |img| URI(img[:src]).path }
    expect(images).to all(satisfy { |path| File.exist?(File.join(SITE_DIR, path)) })
  end

  it "shows the board on the about page" do
    visit "/about.html"
    expect(page).to have_css(".board-table:not(.officers-table) tbody tr", count: 7)
    expect(page).to have_css(".board-table tr", text: /Nicole Dan.*Florida Community Innovation.*2025.*2027.*Dec 31, 2027/m)
    expect(page).to have_css(".board-table tr", text: /Francis Li.*2026.*2029.*Dec 31, 2029/m)
    expect(page).to have_css("a[href='/governance#resolutions']")
  end

  it "shows officers and staff with start dates on the about page" do
    visit "/about.html"
    expect(page).to have_css(".officers-table tbody tr", count: 4)
    page.all(".officers-table tbody tr").each do |row|
      expect(row.text).to match(/[A-Z][a-z]{2} \d{1,2}, \d{4}\z/)
    end
    expect(page).to have_css(".officers-table tr", text: /Counsel.*Jake Durell.*May 19, 2023/m)
  end
end
