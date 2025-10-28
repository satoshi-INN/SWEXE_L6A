class CartitemsController < ApplicationController
  def new
    @cart_item = CartItem.new
  end

  def create
    @cart = Cart.find_or_create_by(id: session[:cart_id])
    session[:cart_id] ||= @cart.id

    @cart_item = @cart.cart_items.new(cart_item_params)
    if @cart_item.save
      redirect_to cart_path(@cart), notice: '商品をカートに追加しました。'
    else
      render :new
    end
  end

  def destroy
    @cart_item = CartItem.find(params[:id])
    @cart_item.destroy
    redirect_to cart_path(@cart_item.cart), notice: 'カートから商品を削除しました。'
  end

  private

  def cart_item_params
    params.require(:cart_item).permit(:qty, :product_id)
  end
end
