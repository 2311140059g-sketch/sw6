class ProductsController < ApplicationController
  def index
    @products = Product.all
  end

  def new
    @product = Product.new
  end

  def create
    @product = Product.new(product_params)

    if @product.save
      cart = current_cart
      cart_item = cart.cart_items.find_by(product_id: @product.id)

      if cart_item
        cart_item.quantity += 1
      else
        cart_item = cart.cart_items.build(product_id: @product.id, quantity: 1)
      end
      cart_item.save

      redirect_to cart_path(cart), notice: "#{@product.name}を登録してカートに追加しました。"
    else
      render :new, status: :unprocessable_entity
    end
  end

  # 👇 追加
  def destroy
    @product = Product.find(params[:id])
    @product.destroy
    redirect_to products_path, notice: "#{@product.name}を削除しました。"
  end

  private

  def product_params
    params.require(:product).permit(:name, :price)
  end
end
