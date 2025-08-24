defmodule Main do
  @moduledoc """
  Módulo principal para contar caracteres en una frase.
  """

  def main() do
    frase = Util.input_data("Ingrese una palabra:")
    contar_caracteres(frase)
  end

  @doc """
  Funcion que cuenta los caracteres de una cadena de texto.

  ## Parámetros
    - `frase`: la cadena de texto a contar.
  """
  def contar_caracteres(frase) do
    longitud = String.length(frase)
    Util.show_message("La longitud de #{frase} es de #{longitud} caracteres")
  end
end

Main.main()
