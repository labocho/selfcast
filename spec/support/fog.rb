# Never talk to the real S3 from specs.
CarrierWave.configure do |config|
  config.fog_credentials = {
    provider: "AWS",
    aws_access_key_id: "test",
    aws_secret_access_key: "test",
    region: "ap-northeast-1",
  }
  config.fog_directory = "selfcast-test"
end

Fog.mock!

RSpec.configure do |config|
  config.before do
    Fog::Mock.reset
    Fog::Storage.new(**CarrierWave::Uploader::Base.fog_credentials).directories.create(key: "selfcast-test")
  end
end
