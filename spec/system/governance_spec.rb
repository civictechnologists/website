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

  it "shows the board on the about page" do
    visit "/about.html"
    expect(page).to have_css(".board-table tbody tr", count: 7)
    expect(page).to have_css(".board-table tr", text: /Nicole Dan.*Florida Community Innovation.*2025.*2027.*Dec 31, 2027/m)
    expect(page).to have_css(".board-table tr", text: /Francis Li.*2026.*2029.*Dec 31, 2029/m)
    expect(page).to have_css("a[href='/governance#resolutions']")
  end
end
