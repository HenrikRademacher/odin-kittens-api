class KittensController < ApplicationController
before_action :find_kitten, only: [ :show, :edit, :update, :destroy ]

  def new
    @kitten = Kitten.new
  end

  def create
    @kitten = Kitten.new(kitten_params)
    if @kitten.save
      redirect_to @kitten
      flash[:notice] = "You created the kitten."
    else
      render :new, status: :unprocessable_entity
      flash[:alert] = "Try again!"
    end
  end

  def index
    @kittens = Kitten.all
  end

  def show
  end

  def edit
  end

  def update
    if @kitten.update(kitten_params)
      redirect_to @kitten
      flash[:notice] = "You updated the kitten."
    else
      render :edit, status: :unprocessable_entity
      flash[:alert] = "Try again!"
    end
  end

  def destroy
    @kitten.destroy
    flash[:notice] = "You deleted the kitten."
    redirect_to kittens_path
  end

private
  def find_kitten
    @kitten = Kitten.find(params[:id])
  end

  def kitten_params
    params.expect(kitten: [ :name, :age, :cuteness, :softness ])
  end
end
