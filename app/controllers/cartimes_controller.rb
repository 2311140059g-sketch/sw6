class CartItemsController < ApplicationController
  def create
    cart = current_cart
    product = Product.find(params[:product_id])
    
    # すでに同じ商品がカートにある場合は数量を加算
    item = cart.cart_items.find_or_initialize_by(product_id: product.id)
    item.quantity ||= 0
    item.quantity += params[:quantity].to_i
    item.save

    redirect_to cart_path(cart), notice: "#{product.name}をカートに追加しました"
  end

  def destroy
    item = CartItem.find(params[:id])
    item.destroy
    redirect_to cart_path(item.cart), notice: "カートから商品を削除しました"
  end
end
