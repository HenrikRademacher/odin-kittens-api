module ApiV1
  class KittensController < ApplicationController
    def index
      @kittens = Kitten.all
      respond_to do | format |
        format.json { render json: @kittens }
        format.xml { render xml: @kittens }
      end
    end

    def show
      @kitten = Kitten.find(params[:id])
      respond_to do | format |
        format.json { render json: @kitten }
        format.xml { render xml: @kitten }
      end
    end
  end
end
