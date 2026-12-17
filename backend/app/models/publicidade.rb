require 'uri'

class Publicidade < ApplicationRecord
  has_many :publicidade_estados, dependent: :destroy
  has_many :estados, through: :publicidade_estados

  has_one_attached :imagem

  validates :titulo, presence: true
  validates :descricao, presence: true
  validates :botao_link, presence: true
  validates :titulo_botao_link, presence: true
  validates :dt_inicio, presence: true
  validates :dt_fim, presence: true
  validates :imagem, presence: true, on: :create
  validates :estado_ids, presence: true

  validate :link_http_seguro
  validate :imagem_aceitavel
  validate :data_fim_maior_ou_igual_inicio
  validate :apenas_uma_publicidade_ativa_no_periodo, unless: :encerrada?

  def encerrada?
    respond_to?(:encerrada_em) && encerrada_em.present?
  end

  private

  def link_http_seguro
    return if botao_link.blank?

    uri = URI.parse(botao_link)
    unless uri.is_a?(URI::HTTP) && uri.host.present? && uri.userinfo.nil?
      errors.add(:botao_link, "deve ser um endereço HTTP ou HTTPS válido")
    end
  rescue URI::InvalidURIError
    errors.add(:botao_link, "deve ser um endereço HTTP ou HTTPS válido")
  end

  def imagem_aceitavel
    return unless imagem.attached?

    unless %w[image/jpeg image/png image/webp].include?(imagem.blob.content_type)
      errors.add(:imagem, "deve ser JPEG, PNG ou WebP")
    end
    if imagem.blob.byte_size > 5.megabytes
      errors.add(:imagem, "deve ter no máximo 5 MB")
    end
  end

  def data_fim_maior_ou_igual_inicio
    return if dt_inicio.blank? || dt_fim.blank?

    if dt_fim < dt_inicio
      errors.add(:dt_fim, "deve ser maior ou igual à data de início")
    end
  end

  def apenas_uma_publicidade_ativa_no_periodo
    return if dt_inicio.blank? || dt_fim.blank?

    conflito = Publicidade
      .where.not(id: id)
      .where(encerrada_em: nil)
      .where("dt_inicio <= ? AND dt_fim >= ?", dt_fim, dt_inicio)

    if conflito.exists?
      errors.add(:base, "Já existe uma publicidade ativa nesse período")
    end
  end
end
