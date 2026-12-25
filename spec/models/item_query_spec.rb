require "rails_helper"

describe ItemQuery do
  let(:channel) { Channel.create!(title: "channel") }

  def create_item(title, description = nil)
    channel.items.create!(title: title, description: description, content_filename: "a.mp3")
  end

  def search(keywords)
    ItemQuery.new("keywords" => keywords).search(channel.items)
  end

  it "requires every keyword to match the title or the description" do
    both = create_item("foo", "bar")
    create_item("foo", "baz")
    expect(search("foo bar")).to eq([both])
  end

  it "returns everything without keywords" do
    item = create_item("foo")
    expect(search(nil)).to eq([item])
    expect(search("")).to eq([item])
  end

  it "treats LIKE wildcards literally" do
    percent = create_item("100% sure")
    create_item("100 sure")
    expect(search("100%")).to eq([percent])
  end

  it "does not allow SQL injection" do
    create_item("foo")
    expect(search("x')OR(1=1)--")).to be_empty
    expect(search("it's")).to be_empty
  end
end
