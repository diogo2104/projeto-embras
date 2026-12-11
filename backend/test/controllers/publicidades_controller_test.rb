require "test_helper"

class PublicidadesControllerTest < ActionDispatch::IntegrationTest
  test "returns JSON for missing publicity" do
    get publicidade_url(-1), as: :json
    assert_response :not_found
    assert_kind_of Array, response.parsed_body.fetch("errors")
  end

  test "rejects missing publicity parameters" do
    post publicidades_url, params: {}, as: :json
    assert_response :bad_request
    assert_kind_of Array, response.parsed_body.fetch("errors")
  end

  test "closing an already closed publicity preserves its timestamp" do
    record = publicidades(:one)
    # Existing fixture does not have an image; set up a previously closed record.
    record.update_columns(encerrada_em: Time.utc(2026, 1, 1))
    before = record.reload.encerrada_em
    patch encerrar_publicidade_url(record), as: :json
    assert_response :success
    assert_equal before, record.reload.encerrada_em
  end
end
