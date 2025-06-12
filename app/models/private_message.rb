class PrivateMessage < ApplicationRecord
  belongs_to :sender, class_name: 'User'
  has_many :recipient_joins, dependent: :destroy
  has_many :recipients, through: :recipient_joins, source: :recipient, dependent: :destroy
end
