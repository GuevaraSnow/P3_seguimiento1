defmodule Main do
  @moduledoc """
  Módulo principal para el cálculo de salarios.
  """

  @doc """
  Inicia el proceso de cálculo de salario solicitando al usuario los datos necesarios.
  """
  def main() do
    nombre = Util.input_data("Ingrese su nombre")
    horas_trabajadas = Util.input_data("Ingrese horas trabajadas")
    horas_extras = Util.input_data("Ingrese horas extras trabajadas")
    valor_hora = Util.input_data("Ingrese valor por hora")


    {horas_trabajadas,_} = Integer.parse(horas_trabajadas) #toma el valor de horas trabajadas y lo pasa a entero

    {valor_hora,_} = Integer.parse(valor_hora) #toma el valor de horas trabajadas y lo pasa a entero

    {horas_extras,_} = Integer.parse(horas_extras) #toma el valor de horas extras y lo pasa a entero

    calcular_salario(horas_trabajadas, valor_hora, horas_extras,nombre)

  end

  @doc """
  Funcion que Calcula  salario base, extras y total de un usuario.

  ## Parámetros
    - `horas_trabajadas`: número de horas trabajadas.
    - `valor_hora`: valor en dinero de una hora de trabajo.
    - `horas_extras`: número de horas extra trabajadas.
    - `nombre`: nombre del trabajador.
  """
  def calcular_salario(horas_trabajadas, valor_hora, horas_extras,nombre) do
    salario_base = horas_trabajadas * valor_hora

    salario_extra = if horas_trabajadas >= 160 do
      horas_extras * valor_hora * 1.25
    else
      horas_extras * valor_hora
    end

    salario_total = salario_base + salario_extra
    Util.show_message("Estimad@ #{nombre} su salario total es: $#{salario_total},siendo un total de $#{salario_base} por sus horas de trabajo normal y $#{salario_extra} por sus horas extras.")
  end
end



Main.main()
