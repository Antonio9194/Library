class CollectionsController < ApplicationController
  before_action :set_collection, only: [ :show, :edit, :update, :destroy ]
  def index
    @collections = Collection.all
  end

  def show
  end

  def new
    @collection = Collection.new
  end

  def create
    @collection = Collection.new(collection_params)
    if @collection.save
      redirect_to root_path
    else
      flash[:alert] = "Something when wrong"
      render :new
    end
  end

  def edit
  end

  def update
    if @collection.update(collection_params)
      redirect_to root_path
    else
      flash[:alert] = "Something went wrong"
      render :edit
    end
  end

  def destroy
    @collection.destroy
    redirect_to root_path
  end

  private

  def set_collection
    @collection = Collection.find(params[:id])
  end

  def collection_params
    params.require(:collection).permit(:name, :year_created)
  end
end
