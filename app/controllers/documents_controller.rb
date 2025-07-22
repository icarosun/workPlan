class DocumentsController < ApplicationController
  before_action :set_document, only: %i[ show edit update ]

  def index
    @documents = Document.all
  end

  def show
  end

  def new
    @document = Document.new
  end

  def create
    @document = Document.new(document_params)
    if @document.save
      redirect_to @document
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @document.update(document_params)
      redirect_to @document
    else
      render :edit, status: :unprocessable_entity 
    end
  end

  private
    def set_document
      @document = Document.find(params[:id])
    end

    def document_params
      params.expect(document: [ :title ])
    end
end
