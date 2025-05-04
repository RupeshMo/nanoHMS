class Announcement < ApplicationRecord
  after_create_commit -> {
  broadcast_prepend_to "announcements", partial: 'receptionists/dashboard/announcement', target: "announcement_stream"
}

end
