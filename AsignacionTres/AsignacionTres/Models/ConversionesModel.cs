using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace AsignacionTres.Models
{
    public class ConversionesModel
    {
        public int ID { get; set; }
        public string NumeroIngresado { get; set; }
        public string BaseEntrada { get; set; }
        public string BaseSalida { get; set; }
        public string Resultado { get; set; }
        public DateTime FechaConversion { get; set; }
    }
}