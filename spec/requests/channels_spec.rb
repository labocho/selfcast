require "rails_helper"

describe "Channels" do
  let!(:user) { User.create!(email: "test@example.com", password: "opensesame") }

  describe "GET /channels" do
    it "works after signing in" do
      get channels_path
      expect(response).to redirect_to(new_user_session_path)

      post user_session_path, params: {user: {email: user.email, password: "opensesame"}}
      get channels_path
      expect(response).to have_http_status(:ok)
      expect(response.body).to include("ログインしました。")
    end
  end

  describe "GET /channels/:id/feed" do
    let(:channel) { Channel.create!(title: "A & B") }

    before { channel.items.create!(title: "t", description: "a <b>\nc", content_filename: "a.mp3") }

    it "renders a podcast feed for the auth token" do
      get channel_feed_path(channel, auth_token: user.authentication_token)
      expect(response).to have_http_status(:ok)
      expect(response.media_type).to eq("application/xml")

      doc = Nokogiri::XML(response.body, &:strict)
      expect(doc.at_xpath("/rss/channel/title").text).to eq("A & B")
      expect(doc.at_xpath("/rss/channel/link").text).to be_present
      expect(doc.at_xpath("//item/enclosure")["url"]).to end_with("/a.mp3")
      expect(doc.at_xpath("//item/description").text.strip).to eq("a &lt;b&gt;<br/>c")
    end

    it "renders a feed for a channel without items" do
      empty = Channel.create!(title: "empty")
      get channel_feed_path(empty, auth_token: user.authentication_token)
      expect(response).to have_http_status(:ok)
      expect(Nokogiri::XML(response.body, &:strict).xpath("//item")).to be_empty
    end

    it "rejects a wrong token" do
      get channel_feed_path(channel, auth_token: "wrong")
      expect(response).to have_http_status(:unauthorized)
    end

    it "rejects Overcast" do
      get channel_feed_path(channel, auth_token: user.authentication_token), headers: {"User-Agent" => "Overcast/3.0"}
      expect(response).to have_http_status(:forbidden)
    end
  end
end
