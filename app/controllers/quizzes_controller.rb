class QuizzesController < ApplicationController
    def index
    end

    def new
        @quiz = Quiz.new
    end

    def show
        @quiz = Quiz.find_by(id: params[:id])
    end

    def create
        @quiz = Quiz.new(quiz_params)
        if @quiz.save
            flash[:notice] = "クイズが終わりました!"
            redirect_to quiz_path(@quiz.id)
        else
            redirect_to :action => "new"
        end
    end
  
  private
    def quiz_params
        params.require(:quiz).permit(:question1, :question2, :question3)
    end
end

