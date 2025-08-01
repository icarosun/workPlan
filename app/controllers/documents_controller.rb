class DocumentsController < ApplicationController
  before_action :set_document, only: %i[ show edit update destroy pdf download ]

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

  def destroy
    @document.destroy
    redirect_to documents_path
  end

  def download
    pdf = Prawn::Document.new
    pdf.text @document.title
    send_data(pdf.render, filename: "Hello.pdf", type: 'application/pdf')
  end

  def pdf
    pdf = Prawn::Document.new
    pdf.text @document.title
    send_data(pdf.render, filename: "#{@document.title}.pdf", type: 'application/pdf', disposition: 'inline')
  end

  private
    def set_document
      @document = Document.find(params[:id])
    end

    def document_params
      params.expect(document: [ :title, :description ])
    end
end
