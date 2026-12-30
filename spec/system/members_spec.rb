require "spec_helper"
require "yaml"

RSpec.describe "Member organizations" do
  members = YAML.safe_load_file(File.join(ROOT_DIR, "_data/members.yml"))

  it "pins every member on the map, inside its edges" do
    visit "/members.html"
    expect(page).to have_css(".map-pin", count: members.size, visible: :all)

    spots = page.all(".map-pin", visible: :all).flat_map { |pin| pin[:style].scan(/[-\d.]+(?=%)/).map(&:to_f) }
    expect(spots.size).to eq(members.size * 2)
    expect(spots).to all(be_between(0, 100))
  end

  it "lists the members and the four action buttons" do
    visit "/members.html"
    members.each { |member| expect(page).to have_css(".member-list a", text: member["name"]) }
    expect(page).to have_css(".action-tile", count: 4)
  end

  it "links to the members page from the about page" do
    visit "/about.html"
    expect(page).to have_no_css(".member-list")
    expect(page).to have_css("a.member-tile[href='/members']", text: "#{members.size} member organizations")
  end

  it "alternates red and blue, swaps them on each load, and matches cards to pins" do
    colors = lambda do |selector|
      page.evaluate_script(<<~JS)
        [...document.querySelectorAll("#{selector}")].map((el) => el.style.getPropertyValue("--member-color"))
      JS
    end

    first, second = Array.new(2) do
      visit "/members.html"
      cards = colors.call(".member-list a:not(.member-join)")
      expect(cards.uniq.size).to eq(2)
      expect(cards.each_cons(2)).to all(satisfy { |a, b| a != b })
      expect(colors.call(".map-pin")).to eq(cards)
      cards
    end
    expect(first.zip(second)).to all(satisfy { |a, b| a != b })
  end

  it "alternates colors across and down in the two phone columns" do
    page.current_window.resize_to(390, 844)
    visit "/members.html"
    colors = page.evaluate_script(<<~JS)
      [...document.querySelectorAll(".member-list a:not(.member-join)")].map((el) => el.style.getPropertyValue("--member-color"))
    JS
    rows = colors.each_slice(2).to_a
    expect(rows.select { |row| row.size == 2 }).to all(satisfy { |a, b| a != b })
    expect(rows.map(&:first).each_cons(2)).to all(satisfy { |a, b| a != b })
  ensure
    page.current_window.resize_to(1024, 768)
  end
end
