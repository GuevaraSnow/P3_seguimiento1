defmodule Util do
   @moduledoc """
    Módulo con funciones que se reutilizan-
    autor: Santiago Guevara.-
    licencia: GNU GPL v3
    """

   def mostrar_mensaje_java(mensaje) do
    System.cmd("java",["-cp", ".", "Mensaje", mensaje])
  end

  def show_message(message) do
   System.cmd("java",["-cp",".","Mensaje",message])
  end

  def input_data(data) do
    System.cmd("java",["-cp",".","Mensaje","input",data])
    |>elem(0)
    |>String.trim()
  end



end
