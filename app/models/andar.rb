class Andar < ApplicationRecord
  self.table_name = "andars" # <--- ADICIONE ISSO
  
  belongs_to :obra

  scope :active, -> { where(deleted_at: nil) }
  scope :ordered, -> { order(:numero) }

  scope :by_creator, ->(user) { where(created_by_id: user.id) }

  validates :numero, presence: true
end