class Listum < ApplicationRecord
  validates :titulo , presence: true
  validates :descricao , length: {maximun: 300}  , presence: true
  validates :feito , inclusion: { in: [true, false] }
end
