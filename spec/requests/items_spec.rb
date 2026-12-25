require "rails_helper"

describe "Items" do
  let(:channel) { Channel.create!(title: "new channel") }
  let!(:user) { User.create!(email: "test@example.com", password: "opensesame") }

  before { sign_in user }

  describe "GET /items" do
    it "lists and searches items" do
      channel.items.create!(title: "apple", content_filename: "a.mp3")
      channel.items.create!(title: "banana", content_filename: "b.mp3")
      get channel_items_path(channel)
      expect(response).to have_http_status(:ok)
      expect(response.body).to include("apple", "banana")

      get channel_items_path(channel, item_query: {keywords: "apple"})
      expect(response.body).to include("apple")
      expect(response.body).not_to include("banana")
    end
  end

  it "creates an item before its file is uploaded and returns a presigned URL" do
    post channel_items_path(channel, format: :json), params: {item: {content_filename: "later.mp3"}}
    expect(response).to have_http_status(:created)
    item = Item.last
    expect(item[:content]).to eq("later.mp3")
    expect(item.title).to eq("later.mp3")
    expect(response.parsed_body["presigned_url"]).to include("/uploads/item/content/#{item.id}/later.mp3", "X-Amz-Signature")
  end

  it "uploads a file from the form" do
    file = Rack::Test::UploadedFile.new(StringIO.new("audio"), "audio/mpeg", original_filename: "voice.mp3")
    post channel_items_path(channel), params: {item: {title: "voice", content: file}}
    item = Item.last
    expect(response).to redirect_to(channel_item_path(channel, item))
    expect(item.reload.content.read).to eq("audio")
  end

  it "shows the form again when there is no file" do
    post channel_items_path(channel), params: {item: {title: "voice"}}
    expect(response).to have_http_status(:ok)
    expect(response.body).to include("validation-errors")
  end

  it "redirects to S3 for downloads" do
    item = channel.items.create!(content_filename: "a.mp3")
    item.reload # the storage path contains the id
    get channel_item_download_path(channel, item)
    expect(response).to redirect_to(item.content.url)
    get channel_item_file_path(channel, item)
    expect(response).to redirect_to(item.content.url)
  end
end
