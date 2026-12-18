xml.instruct! :xml, :version => "1.0"
xml.rss :version => "2.0", "xmlns:dc" => "http://purl.org/dc/elements/1.1/", "xmlns:atom" => "http://www.w3.org/2005/Atom" do
  xml.channel do
    xml.title t(:application_name)
    xml.description t(:meta_description)
    xml.link root_url
    xml.language I18n.locale.to_s
    xml.tag! "atom:link", :href => feed_url, :rel => "self", :type => "application/rss+xml"

    (@blogs + @questions + @talks).sort_by(&:created_at).reverse_each do |article|
      url = polymorphic_url(article)

      xml.item do
        xml.title article.title
        xml.tag! "dc:creator", article.user.name
        xml.pubDate article.created_at.rfc2822
        xml.link url
        xml.guid url, :isPermaLink => "true"
        xml.description article.content.to_plain_text
      end
    end
  end
end
