require "spec_helper"
require "yaml"
require "date"

RSpec.describe "Meetings" do
  meetings = YAML.safe_load_file(File.join(ROOT_DIR, "_data/meetings.yml"), permitted_classes: [Date])
  records = %w[approved unapproved summary agenda held scheduled closed]
  types = YAML.safe_load_file(File.join(ROOT_DIR, "_data/meeting_types.yml"))

  it "lists every meeting, newest first, with a known type and record" do
    milestones, held = meetings.partition { |m| m["type"] == "Milestone" }
    expect(milestones.filter_map { |m| m["record"] }).to be_empty
    expect(held.map { |m| m["record"] } - records).to be_empty
    expect(meetings.map { |m| m["type"] } - types.map { |t| t["name"] }).to be_empty

    visit "/meetings.html"
    ids = page.all(".meeting").map { |m| m[:id] }
    expect(ids).to eq(meetings.map { |m| m["date"].to_s })
    expect(ids).to eq(ids.uniq.sort.reverse)
  end

  it "gives every entry a drawing that exists" do
    visit "/meetings.html"
    images = page.all(".meeting-art").map { |img| URI(img[:src]).path }
    expect(images.size).to eq(meetings.size)
    expect(images).to all(satisfy { |path| File.file?(File.join(SITE_DIR, path)) })
  end

  it "has a strip of years and key events, oldest first, that links to the entries" do
    visit "/meetings.html"
    years = meetings.map { |m| m["date"].year }.uniq.sort
    expect(page.all(".year-strip-year").map(&:text)).to eq(years.map(&:to_s))
    events = page.all(".year-strip ul a").map { |a| URI(a[:href]).fragment }
    expect(events).to eq(meetings.select { |m| m["highlight"] }.map { |m| m["date"].to_s }.reverse)
    page.all(".year-strip a").each { |a| expect(page).to have_css("[id='#{URI(a[:href]).fragment}']") }
  end

  it "opens the minutes" do
    visit "/meetings.html"
    entry = page.find("[id='2023-12-18']")
    expect(entry).to have_no_text("Notes are open by default")
    entry.find("summary").click
    expect(entry).to have_text("Notes are open by default")
  end

  it "links only to pages and files that exist" do
    paths = meetings.flat_map { |m| (m["links"] || []).map { |l| l["url"] } }.select { |u| u.start_with?("/") }
    missing = paths.reject { |p| File.file?(File.join(SITE_DIR, p)) || File.file?(File.join(SITE_DIR, "#{p}.html")) }
    expect(missing).to be_empty
  end

  it "keeps email addresses and meeting links out of the record" do
    raw = File.read(File.join(ROOT_DIR, "_data/meetings.yml"))
    expect(raw).not_to match(/\S+@\S+\.\w+|zoom\.us|meet\.google|docs\.google|drive\.google/)
  end

  it "is linked from the governance sections" do
    ["/about.html", "/governance.html"].each do |path|
      visit path
      expect(page).to have_css("a[href='/meetings']")
    end
  end
end
