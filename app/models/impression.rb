# 글 조회 기록
class Impression < ApplicationRecord
  belongs_to :impressionable, polymorphic: true
  belongs_to :user, optional: true

  store :params
end
