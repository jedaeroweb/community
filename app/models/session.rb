class Session < ApplicationRecord
  include LoginSession

  belongs_to :user
end
