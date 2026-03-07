class ScootersController < ApplicationController
    def index
    end

    def new
        @scooter = Scooter.new
    end

    def show
        @scooter = Scooter.find_by(id: params[:id])
    end

    def create
        @scooter = Scooter.new(scooter_params)
        if @scooter.save
            flash[:notice] = "診断が完了しました"
            puts "保存された値:"
            puts @scooter.inspect
            redirect_to @scooter
        else
            puts "保存失敗"
            render :new
        end
    end
  
  private
    def scooter_params
        params.require(:scooter).permit(:question1, :question2, :question3)
    end
end

