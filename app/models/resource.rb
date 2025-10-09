class Resource < ApplicationRecord
  include PgSearch::Model
  has_one_attached :file

  validate :acceptable_file

  pg_search_scope :search_by_content,
                  against: [ :title, :description ],
                  using: {
                    tsearch: { prefix: true } # Permite búsquedas parciales al inicio de las palabras
                  }

  private

  def acceptable_file
    return unless file.attached?

    unless file.byte_size <= 50.megabyte
      errors.add(:file, "is too big")
    end

    acceptable_types = [ "application/pdf", "video/mp4", "image/jpeg", "image/png" ]
    unless acceptable_types.include?(file.content_type)
      errors.add(:file, "must be a PDF, MP4, JPEG, or PNG")
    end
  end
end
