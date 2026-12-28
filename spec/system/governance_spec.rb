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
    visit "/governance.html"
    linked = page.all("a[href$='.pdf']").map { |a| File.basename(URI(a[:href]).path) }.sort
    posted = Dir.children(File.join(SITE_DIR, "assets/documents/governance")).sort
    expect(linked).to eq(posted)
  end
end
