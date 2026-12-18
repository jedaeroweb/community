# Set the host name for URL creation
SitemapGenerator::Sitemap.default_host = "https://community.jedaeroweb.co.kr"

# 루트(/)는 sitemap_generator 가 자동으로 추가함
SitemapGenerator::Sitemap.create do
  # 공개(enable) 상태인 글만 등록
  [Blog, Notice, Question, Market, Gallery, Job, Talk].each do |model|
    records = model.where(enable: true)

    add polymorphic_path(model), priority: 0.9, changefreq: 'weekly', lastmod: records.maximum(:updated_at)

    records.find_each do |record|
      add polymorphic_path(record), lastmod: record.updated_at
    end
  end

  # 태그 페이지는 이야기마당 글만 보여주므로 Talk 기준으로 계산 (TagsController 의 noindex 기준과 동일)
  min_talks = ApplicationController::MIN_TALKS_FOR_TAG_INDEX

  ActsAsTaggableOn::Tag.where(taggings_count: min_talks..).find_each do |tag|
    talks = Talk.where(enable: true).tagged_with(tag.name)
    next if talks.count < min_talks

    add tag_path(tag: tag.name), priority: 0.6, changefreq: 'weekly', lastmod: talks.maximum(:updated_at)
  end
end
