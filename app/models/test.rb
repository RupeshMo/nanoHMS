class Test < ApplicationRecord
  belongs_to :consultation
  enum status: { pending: 0, completed: 1, in_progress: 2 }

end
