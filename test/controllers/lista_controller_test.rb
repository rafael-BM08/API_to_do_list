require "test_helper"

class ListaControllerTest < ActionDispatch::IntegrationTest
  setup do
    @listum = lista(:one)
  end

  test "should get index" do
    get lista_url, as: :json
    assert_response :success
  end

  test "should create listum" do
    assert_difference("Listum.count") do
      post lista_url, params: { listum: { descricao: @listum.descricao, feito: @listum.feito, titulo: @listum.titulo } }, as: :json
    end

    assert_response :created
  end

  test "should show listum" do
    get listum_url(@listum), as: :json
    assert_response :success
  end

  test "should update listum" do
    patch listum_url(@listum), params: { listum: { descricao: @listum.descricao, feito: @listum.feito, titulo: @listum.titulo } }, as: :json
    assert_response :success
  end

  test "should destroy listum" do
    assert_difference("Listum.count", -1) do
      delete listum_url(@listum), as: :json
    end

    assert_response :no_content
  end
end
