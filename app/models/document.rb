class Document < ApplicationRecord
  has_rich_text :description :justify :goals :methodology
  validates :title, presence: true
end
