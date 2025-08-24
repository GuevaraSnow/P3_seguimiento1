defmodule Main do
  @moduledoc """
  Módulo principal para la conversión de texto a mayúsculas sostenidas.
  """

  def main() do
    frase = Util.input_data("Ingrese una palabra")
    convertir_mayusculas(frase)
  end

  @doc """
  Funcion que convierte una cadena de texto a mayúsculas sostenidas.

  ## Parámetros
    - `frase`: la cadena de texto a convertir.
  """
  def convertir_mayusculas(frase) do
    mayuscula = String.upcase(frase)
    Util.show_message("La frase en mayúsculas es: #{mayuscula}")
  end
end


Main.main()
