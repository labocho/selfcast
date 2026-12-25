module ApplicationHelper
  def br(text)
    return unless text
    text.split("\n").map{|line|
      h(line)
    }.join("<br/>").html_safe
  end

  def icon(name, size = nil)
    # lg, 2x, 3x, 4x, 5x are available for size
    size = "fa-#{size}" if size
    content_tag("i", "", class: ["fa", "fa-#{name}", size].compact) + " ".html_safe
  end
end
