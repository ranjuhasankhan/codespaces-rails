
class CartController < ApplicationController
  before_action :initialize_cart

  def show
    @cart_items = cart_items
  end

  def add_item
    product_id = params[:product_id].to_s
    quantity = params[:quantity].to_i > 0 ? params[:quantity].to_i : 1
    session[:cart][product_id] ||= 0
    session[:cart][product_id] += quantity
    redirect_to cart_show_path, notice: 'Product added to cart.'
  end

  def remove_item
    product_id = params[:product_id].to_s
    session[:cart].delete(product_id)
    redirect_to cart_show_path, notice: 'Product removed from cart.'
  end

  def update_item
    product_id = params[:product_id].to_s
    quantity = params[:quantity].to_i
    if quantity > 0
      session[:cart][product_id] = quantity
      notice = 'Cart updated.'
    else
      session[:cart].delete(product_id)
      notice = 'Product removed from cart.'
    end
    redirect_to cart_show_path, notice: notice
  end

  private

  def initialize_cart
    session[:cart] ||= {}
  end

  def cart_items
    Product.find(session[:cart].keys).map do |product|
      quantity = session[:cart][product.id.to_s]
      { product: product, quantity: quantity }
    end
  end
end
