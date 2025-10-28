class CartitemsController < ApplicationController
  def create
    cart = current_cart
    product = Product.find(params[:product_id])
    cart_item = cart.cart_items.find_by(product_id: product.id)

    if cart_item
      cart_item.quantity += 1
    else
      cart_item = cart.cart_items.build(product_id: product.id, quantity: 1)
    end

    cart_item.save
    redirect_to cart_path(cart), notice: "#{product.name}をカートに追加しました。"
  end

  def destroy
    cart_item = CartItem.find(params[:id])
    cart_item.destroy
    redirect_to cart_path(current_cart), notice: "商品を削除しました。"
  end
end
