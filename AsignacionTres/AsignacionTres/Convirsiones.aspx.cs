using System;
using System.Text.RegularExpressions;
using AsignacionTres.Models;
using AsignacionTres.Data;

namespace AsignacionTres.Web
{
    public partial class Conversiones : System.Web.UI.Page
    {
        private ConversionesRepository repo = new ConversionesRepository();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CargarConversiones();
            }
        }

        private void CargarConversiones()
        {
            gvConversiones.DataSource = repo.ObtenerTodos();
            gvConversiones.DataBind();
        }

        protected void btnConvertir_Click(object sender, EventArgs e)
        {
            lblError.Visible = false;
            lblResultado.Visible = false;

            string numero = txtNumero.Text.Trim();
            int baseEntrada = int.Parse(ddlBaseEntrada.SelectedValue);
            int baseSalida = int.Parse(ddlBaseSalida.SelectedValue);

            if (baseEntrada == baseSalida)
            {
                lblError.Text = "La base de entrada y salida no pueden ser iguales.";
                lblError.Visible = true;
                return;
            }

            if (!ValidarNumeroPorBase(numero, baseEntrada))
            {
                lblError.Text = "Número inválido para la base seleccionada.";
                lblError.Visible = true;
                return;
            }

            try
            {
                string resultado = ConvertirBases(numero, baseEntrada, baseSalida);

                lblResultado.Text = $"Resultado: {resultado}";
                lblResultado.Visible = true;

                // Guardar en BD
                var conversion = new ConversionesModel
                {
                    NumeroIngresado = numero,
                    BaseEntrada = baseEntrada.ToString(),
                    BaseSalida = baseSalida.ToString(),
                    Resultado = resultado,
                    FechaConversion = DateTime.Now
                };

                repo.Insertar(conversion);
                CargarConversiones();

            }
            catch (Exception ex)
            {
                lblError.Text = "Error: " + ex.Message;
                lblError.Visible = true;
            }
        }

        private bool ValidarNumeroPorBase(string numero, int baseNum)
        {
            string patron;
            switch (baseNum)
            {
                case 2:
                    patron = "^[01]+$";
                    break;
                case 8:
                    patron = "^[0-7]+$";
                    break;
                case 10:
                    patron = "^[0-9]+$";
                    break;
                case 16:
                    patron = "^[0-9a-fA-F]+$";
                    break;
                default:
                    patron = "";
                    break;
            }
            return Regex.IsMatch(numero, patron);
        }

        private string ConvertirBases(string numero, int baseEntrada, int baseSalida)
        {
            int decimalVal = Convert.ToInt32(numero, baseEntrada);
            string resultado;
            switch (baseSalida)
            {
                case 2:
                    resultado = Convert.ToString(decimalVal, 2);
                    break;
                case 8:
                    resultado = Convert.ToString(decimalVal, 8);
                    break;
                case 10:
                    resultado = decimalVal.ToString();
                    break;
                case 16:
                    resultado = Convert.ToString(decimalVal, 16).ToUpper();
                    break;
                default:
                    throw new ArgumentException("Base destino inválida");
            }
            return resultado;
        }

        protected void btnLimpiar_Click(object sender, EventArgs e)
        {
            txtNumero.Text = "";
            lblError.Visible = false;
            lblResultado.Visible = false;
            ddlBaseEntrada.SelectedValue = "10";
            ddlBaseSalida.SelectedValue = "16";
        }

        // GridView events for CRUD:

        protected void gvConversiones_RowEditing(object sender, System.Web.UI.WebControls.GridViewEditEventArgs e)
        {
            gvConversiones.EditIndex = e.NewEditIndex;
            CargarConversiones();
        }

        protected void gvConversiones_RowCancelingEdit(object sender, System.Web.UI.WebControls.GridViewCancelEditEventArgs e)
        {
            gvConversiones.EditIndex = -1;
            CargarConversiones();
        }

        protected void gvConversiones_RowUpdating(object sender, System.Web.UI.WebControls.GridViewUpdateEventArgs e)
        {
            int id = Convert.ToInt32(gvConversiones.DataKeys[e.RowIndex].Value);
            var row = gvConversiones.Rows[e.RowIndex];

            // Usamos FindControl para obtener los TextBox dentro de las celdas en modo edición
            var txtNumeroIngresado = row.FindControl("txtNumeroIngresado") as System.Web.UI.WebControls.TextBox;
            var txtBaseEntrada = row.FindControl("txtBaseEntrada") as System.Web.UI.WebControls.TextBox;
            var txtBaseSalida = row.FindControl("txtBaseSalida") as System.Web.UI.WebControls.TextBox;
            var txtResultado = row.FindControl("txtResultado") as System.Web.UI.WebControls.TextBox;

            if (txtNumeroIngresado == null || txtBaseEntrada == null || txtBaseSalida == null || txtResultado == null)
            {
                lblError.Text = "Error al obtener los controles para actualizar.";
                lblError.Visible = true;
                return;
            }

            string numeroIngresado = txtNumeroIngresado.Text;
            string baseEntrada = txtBaseEntrada.Text;
            string baseSalida = txtBaseSalida.Text;
            string resultado = txtResultado.Text;

            if (string.IsNullOrWhiteSpace(numeroIngresado) ||
                string.IsNullOrWhiteSpace(baseEntrada) ||
                string.IsNullOrWhiteSpace(baseSalida) ||
                string.IsNullOrWhiteSpace(resultado))
            {
                lblError.Text = "Todos los campos son requeridos para actualizar.";
                lblError.Visible = true;
                return;
            }

            try
            {
                var conversion = new ConversionesModel
                {
                    ID = id,
                    NumeroIngresado = numeroIngresado,
                    BaseEntrada = baseEntrada,
                    BaseSalida = baseSalida,
                    Resultado = resultado,
                    FechaConversion = DateTime.Now
                };

                repo.Actualizar(conversion);

                gvConversiones.EditIndex = -1;
                CargarConversiones();
                lblError.Visible = false;
            }
            catch (Exception ex)
            {
                lblError.Text = "Error actualizando: " + ex.Message;
                lblError.Visible = true;
            }
        }

        protected void gvConversiones_RowDeleting(object sender, System.Web.UI.WebControls.GridViewDeleteEventArgs e)
        {
            int id = Convert.ToInt32(gvConversiones.DataKeys[e.RowIndex].Value);

            try
            {
                repo.Eliminar(id);
                CargarConversiones();
                lblError.Visible = false;
            }
            catch (Exception ex)
            {
                lblError.Text = "Error eliminando: " + ex.Message;
                lblError.Visible = true;
            }
        }
    }
}
