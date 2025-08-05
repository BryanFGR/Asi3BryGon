using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using AsignacionTres.Models;

namespace AsignacionTres.Data
{
    public class ConversionesRepository
    {
        public void Insertar(ConversionesModel conversion)
        {
            using (SqlConnection con = Conexion.ObtenerConexion())
            {
                SqlCommand cmd = new SqlCommand("sp_insertarConversion", con);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@NumeroIngresado ", conversion.NumeroIngresado);
                cmd.Parameters.AddWithValue("@BaseEntrada ", conversion.BaseEntrada);
                cmd.Parameters.AddWithValue("@BaseSalida ", conversion.BaseSalida);
                cmd.Parameters.AddWithValue("@Resultado ", conversion.Resultado);
                cmd.Parameters.AddWithValue("@FechaConversion ", conversion.FechaConversion);

                con.Open();
                cmd.ExecuteNonQuery();
            }
        }

        public List<ConversionesModel> ObtenerTodos()
        {
            List<ConversionesModel> lista = new List<ConversionesModel>();
            using (SqlConnection con = Conexion.ObtenerConexion())
            {
                SqlCommand cmd = new SqlCommand("sp_obtenerConversiones", con);
                cmd.CommandType = CommandType.StoredProcedure;
                con.Open();
                SqlDataReader reader = cmd.ExecuteReader();

                while (reader.Read())
                {
                    lista.Add(new ConversionesModel
                    {
                        ID = Convert.ToInt32(reader["ID"]),
                        NumeroIngresado = reader["NumeroIngresado"].ToString(),
                        BaseEntrada = reader["BaseEntrada"].ToString(),
                        BaseSalida = reader["BaseSalida"].ToString(),
                        Resultado = reader["Resultado"].ToString(),
                        FechaConversion = Convert.ToDateTime(reader["FechaConversion"]),
                    });
                }
            }
            return lista;
        }

        public List<ConversionesModel> Buscar(string filtro)
        {
            List<ConversionesModel> lista = new List<ConversionesModel>();
            using (SqlConnection con = Conexion.ObtenerConexion())
            {
                SqlCommand cmd = new SqlCommand("sp_buscarConversion", con);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@Filtro", filtro);
                con.Open();
                SqlDataReader reader = cmd.ExecuteReader();

                while (reader.Read())
                {
                    lista.Add(new ConversionesModel
                    {
                        ID = Convert.ToInt32(reader["ID"]),
                        NumeroIngresado = reader["NumeroIngresado"].ToString(),
                        BaseEntrada = reader["BaseEntrada"].ToString(),
                        BaseSalida = reader["BaseSalida"].ToString(),
                        FechaConversion = Convert.ToDateTime(reader["FechaConversion"]),
                    });
                }
            }
            return lista;
        }

        public void Eliminar(int id)
        {
            using (SqlConnection con = Conexion.ObtenerConexion())
            {
                SqlCommand cmd = new SqlCommand("sp_eliminarConversion", con);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@Id", id);
                con.Open();
                cmd.ExecuteNonQuery();
            }
        }

        public void Actualizar(ConversionesModel conversiones)
        {
            using (SqlConnection con = Conexion.ObtenerConexion())
            {
                SqlCommand cmd = new SqlCommand("sp_actualizarConversion", con);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@ID", conversiones.ID);
                cmd.Parameters.AddWithValue("@NumeroIngresado", conversiones.NumeroIngresado);
                cmd.Parameters.AddWithValue("@BaseEntrada", conversiones.BaseEntrada);
                cmd.Parameters.AddWithValue("@BaseSalida", conversiones.BaseSalida);
                cmd.Parameters.AddWithValue("@Resultado", conversiones.Resultado);
                cmd.Parameters.AddWithValue("@FechaConversion", conversiones.FechaConversion);
                con.Open();
                cmd.ExecuteNonQuery();
            }
        }
    }
}
