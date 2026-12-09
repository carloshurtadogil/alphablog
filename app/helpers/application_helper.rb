module ApplicationHelper
  def gravatar_for(user, options = { size: 80 })
    gravatar_id = Digest::MD5.hexdigest(user.email.downcase)
    size = options[:size]
    gravatar_url = "https://secure.gravatar.com/avatar/#{gravatar_id}?s=#{size}"
    image_tag(gravatar_url, alt: user.username, class: "rounded-circle")
  end

  # Render pagination with Bootstrap 5 markup by default. will_paginate's ActionView
  # helper ignores the global :renderer option, so it is set here instead.
  def will_paginate(collection = nil, options = {})
    options, collection = collection, nil if collection.is_a?(Hash)
    super(collection, { renderer: Bootstrap5LinkRenderer }.merge(options))
  end
end
