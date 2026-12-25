class ItemQuery
  include ActiveModel::Conversion
  extend ActiveModel::Naming
  attr_accessor :keywords

  def initialize(attributes = nil)
    attributes ||= {}
    %w(keywords).each do |name|
      send("#{name}=", attributes[name])
    end
  end

  def persisted?
    false
  end

  def search(scope = Item)
    keywords.to_s.split.inject(scope) do |result, keyword|
      pattern = "%#{ActiveRecord::Base.sanitize_sql_like(keyword)}%"
      result.where("title LIKE :pattern OR description LIKE :pattern", pattern: pattern)
    end
  end
end
