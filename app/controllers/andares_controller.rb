class AndaresController < ApplicationController
  before_action :set_obra
  before_action :set_andar, only: [:edit, :update, :destroy]

  def new
    @andar = @obra.andares.build
  end

  def create
    @andar = @obra.andares.build(andar_params)
    @andar.created_by_id = current_user.id 
    @andar.created_at = Time.current

    if @andar.save
      redirect_to obra_path(@obra), notice: "Andar cadastrado com sucesso!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    @andar.updated_by_id = current_user.id
    @andar.updated_at = Time.current
    if @andar.update(andar_params)
      redirect_to @obra, notice: "Andar atualizado!"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy

    @andar.update!(
        deleted_at: Time.current,
        deleted_by_id: current_user.id
    )

    redirect_to @obra, notice: "Andar removido com sucesso."
  end

  private

  def set_obra
    @obra = Obra.find(params[:obra_id])
  end

  def set_andar
    @andar = @obra.andares.find(params[:id])
  end

  def andar_params
    params.require(:andar).permit(:numero, :descricao)
  end
end