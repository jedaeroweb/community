module JsonLdHelper
  # </script> 등이 포함된 사용자 입력이 스크립트를 깨거나 주입되지 않도록 이스케이프해서 출력
  def json_ld_script(data)
    return if data.blank?

    content_tag(:script, raw(json_escape(data.to_json)), type: 'application/ld+json')
  end

  def json_ld_publisher
    {
      "@type": "Organization",
      "name": t(:service_name),
      "url": root_url,
      "logo": {
        "@type": "ImageObject",
        "url": "#{request.base_url}/android-chrome-512x512.png"
      }
    }
  end

  # url 은 회원이 등록한 홈페이지, 없으면 회원 페이지
  def json_ld_author(user)
    return { "@type": "Person", "name": "익명" } unless user

    homepage = user.url if user.url.to_s.match?(%r{\Ahttps?://}i)
    { "@type": "Person", "name": user.name.presence || "익명", "url": homepage || (user_url(user) if user.enable) }.compact
  end

  # 홈 > 게시판 > 글
  def breadcrumb_json_ld(record)
    crumbs = [
      [t(:service_name), root_url],
      [record.model_name.human, polymorphic_url(record.class)],
      [record.title, polymorphic_url(record)]
    ]

    {
      "@context": "https://schema.org",
      "@type": "BreadcrumbList",
      "itemListElement": crumbs.each.with_index(1).map do |(name, url), position|
        { "@type": "ListItem", "position": position, "name": name, "item": url }
      end
    }
  end

  def item_list_json_ld(records)
    {
      "@context": "https://schema.org",
      "@type": "ItemList",
      "itemListElement": records.each.with_index(1).map do |record, position|
        { "@type": "ListItem", "position": position, "name": record.title, "url": polymorphic_url(record) }
      end
    }
  end

  def json_ld_tag(type='website', options: {})
    data = case type.to_s
           when "organization"
             {
               "@context": "https://schema.org",
               "@type": "Organization",
               "url": root_url,
               "name": options[:name] || Rails.application.class.module_parent_name,
               "contactPoint": {
                 "@type": "ContactPoint",
                 "telephone": options[:phone] || "+82-2-0000-0000",
                 "contactType": "customer service",
                 "areaServed": "KR",
                 "availableLanguage": ["Korean", "English"]
               },
               "sameAs": options[:same_as] || []
             }

           when "local_business"
             {
               "@context": "https://schema.org",
               "@type": options[:business_type] || "LocalBusiness",
               "name": options[:name] || "My Business",
               "address": {
                 "@type": "PostalAddress",
                 "streetAddress": options[:street] || "서울시 종로구 123",
                 "addressLocality": options[:city] || "서울",
                 "postalCode": options[:zip] || "03000",
                 "addressCountry": "KR"
               },
               "telephone": options[:phone] || "+82-2-0000-0000",
               "url": root_url
             }

           else
             {
               "@context": "https://schema.org",
               "@type": "WebSite",
               "url": root_url,
               "name": options[:name] || t(:service_name),
               "description":  I18n.t(:meta_description, default: "jedaeroweb.co.kr's good site"),
               "publisher": json_ld_publisher
             }
           end

    return data
  end

  def json_ld_for_blog(post)
    {
      "@context": "https://schema.org",
      "@type": "BlogPosting",
      "mainEntityOfPage": {
        "@type": "WebPage",
        "@id": blog_url(post)
      },
      "headline": post.title,
      "description": controller.send(:seo_excerpt, post.description.presence || post.content),
      "image": controller.send(:seo_absolute_url, post.blog_picture&.picture&.url) || t(:meta_image),
      "author": json_ld_author(post.user),
      "publisher": json_ld_publisher,
      "genre": post.blog_category.title,
      "datePublished": post.created_at.iso8601,
      "dateModified": post.updated_at.iso8601
    }.compact
  end

  def json_ld_for_gallery(gallery)
    {
      "@context": "https://schema.org",
      "@type": "ImageGallery",
      "name": gallery.title,
      "url": gallery_url(gallery),
      "image": {
          "@type": "ImageObject",
          "url": controller.send(:seo_absolute_url, gallery.photo.url),
          "caption": gallery.title,
          "thumbnailUrl": controller.send(:seo_absolute_url, sl_get_thumb(gallery.photo.to_s,'medium'))
        },
      "datePublished": gallery.created_at.iso8601,
      "dateModified": gallery.updated_at.iso8601
    }
  end

  def json_ld_for_faq_page(faqs)
    {
      "@context": "https://schema.org",
      "@type": "FAQPage",
      "mainEntity": faqs.map do |faq|
        {
          "@type": "Question",
          "name": faq.title,
          "acceptedAnswer": {
            "@type": "Answer",
            "text": faq.content.to_plain_text
          }
        }
      end
    }
  end

  def json_ld_for_profile()
    {
      "@context": "https://schema.org",
      "@type": "ProfilePage",
      "mainEntity": {
        "@type": "Person",
        "name": "정진규",
        "url": t(:site_full_url),
        "image": asset_url('intro.jpg'),
        "jobTitle": "은퇴자",
        "birthDate": "1953-11-02"
      }
    }
  end


  def article_json_ld(record)
    {
      "@context": "https://schema.org",
      "@type": "Article",
      "headline": record.try(:title) || record.try(:name),
      "description": controller.send(:seo_excerpt, record.content),
      "image": @meta_image.presence || t(:meta_image),
      "author": record.respond_to?(:user) ? json_ld_author(record.user) : json_ld_publisher,
      "publisher": json_ld_publisher,
      "datePublished": record.created_at.iso8601,
      "dateModified": record.updated_at.iso8601,
      "mainEntityOfPage": {
        "@type": "WebPage",
        "@id": polymorphic_url(record)   # <- 여기서 자동 처리
      }
    }
  end


  # 답변이 없는 질문은 Google QAPage 대상이 아니므로 출력하지 않는다
  def qa_page_jsonld(question)
    return if question.answers.empty?

    {
      "@context": "https://schema.org",
      "@type": "QAPage",
      "mainEntity": build_question_entity(question)
    }
  end

  private

  def build_question_entity(question)
    accepted, others = question.answers.includes(:user, :rich_text_content).partition(&:accepted)

    entity = {
      "@type": "Question",
      "name": question.title.to_s.squish,
      "text": question.content.to_plain_text.squish.presence || question.title.to_s.squish,
      "answerCount": accepted.size + others.size,
      "upvoteCount": question.cached_votes_up.to_i,
      "datePublished": question.created_at.iso8601,
      "author": json_ld_author(question.user)
    }

    entity["acceptedAnswer"] = build_answer_entity(question, accepted.first) if accepted.any?

    suggested = accepted.drop(1) + others
    entity["suggestedAnswer"] = suggested.map { |answer| build_answer_entity(question, answer) } if suggested.any?

    entity
  end

  def build_answer_entity(question, answer)
    {
      "@type": "Answer",
      "text": answer.content.to_plain_text.squish,
      "url": "#{question_url(question)}#answer-#{answer.id}",
      "upvoteCount": answer.get_upvotes.size,
      "datePublished": answer.created_at.iso8601,
      "author": json_ld_author(answer.user)
    }
  end
end
