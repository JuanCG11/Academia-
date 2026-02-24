defmodule Plataforma do

  def validar_acceso(nombre, edad, credenciales, intentos) do

    unless credenciales do
      {:error, "No tiene credenciales válidas"}

    else

      if edad < 18 do
        {:error, "Usuario menor de edad"}

      else

        if intentos >= 3 do
          {:error, "Cuenta bloqueada"}

        else
          {:ok, "Acceso concedido"}

        end

      end

    end

  end

end



IO.inspect Plataforma.validar_acceso("Juan", 20, true, 1)
IO.inspect Plataforma.validar_acceso("Camilo", 17, true, 0)
IO.inspect Plataforma.validar_acceso("Ana", 22, false, 0)
IO.inspect Plataforma.validar_acceso("Luis", 25, true, 3)
