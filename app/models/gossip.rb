class Gossip < ApplicationRecord
validates :title, presence: true, length: { in: 3..14 }
validates :content, presence: true

  belongs_to :user
  has_many :tag_gossips, dependent: :destroy
  has_many :tags, through: :tag_gossips, dependent: :destroy
  has_many :comments, dependent: :destroy
  has_many :likes, as: :likeable, dependent: :destroy
  

end
