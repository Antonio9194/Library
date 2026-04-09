class BooksController < ApplicationController
  before_action :set_collection
  before_action :set_book, only: [ :show, :edit, :update, :destroy ]
  def index
    @books = @collection.books
  end

  def show
  end

  def new
    @book = @collection.books.new
  end

  def create
    @book = @collection.books.new(books_params)
    if @book.save
      redirect_to collection_path(@collection)
    else
      flash[:alert] = "Something went wrong"
      render :new
    end
  end

  def edit
  end

  def update
    if @book.update(books_params)
      redirect_to collection_path(@collection)
    else
      flash[:alert] = "Something went wrong"
      render :edit
    end
  end

  def destroy
    @book.destroy
    redirect_to collection_path(@collection)
  end

  private

  def set_collection
    @collection = Collection.find(params[:collection_id])
  end

  def set_book
   @book = @collection.books.find(params[:id])
  end

  def books_params
    params.require(:book).permit(:name, :author, :status, :rating)
  end
end
