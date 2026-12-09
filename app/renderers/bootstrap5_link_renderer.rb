require "will_paginate/view_helpers/action_view"

# Renders will_paginate links using Bootstrap 5 pagination markup.
class Bootstrap5LinkRenderer < WillPaginate::ActionView::LinkRenderer
  protected

  def html_container(html)
    tag(:nav, tag(:ul, html, class: "pagination"), container_attributes.merge("aria-label" => "Pagination"))
  end

  def container_attributes
    super.except(:class)
  end

  def page_number(page)
    if page == current_page
      tag(:li, tag(:span, page, class: "page-link", "aria-current" => "page"), class: "page-item active")
    else
      tag(:li, link(page, page, class: "page-link", rel: rel_value(page)), class: "page-item")
    end
  end

  def gap
    tag(:li, tag(:span, "&hellip;", class: "page-link"), class: "page-item disabled")
  end

  def previous_or_next_page(page, text, _classname, aria_label = nil)
    if page
      tag(:li, link(text, page, class: "page-link", "aria-label" => aria_label), class: "page-item")
    else
      tag(:li, tag(:span, text, class: "page-link"), class: "page-item disabled")
    end
  end
end
