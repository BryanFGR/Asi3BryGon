<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Conversiones.aspx.cs" Inherits="AsignacionTres.Web.Conversiones" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Base Converter Pro</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            background: #0a0a0a;
            font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, 'SF Pro Display', sans-serif;
            color: #ffffff;
            min-height: 100vh;
            overflow-x: hidden;
        }

        .app-container {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
            background: 
                radial-gradient(circle at 20% 80%, rgba(120, 119, 198, 0.3) 0%, transparent 50%),
                radial-gradient(circle at 80% 20%, rgba(255, 255, 255, 0.05) 0%, transparent 50%),
                radial-gradient(circle at 40% 40%, rgba(120, 119, 198, 0.1) 0%, transparent 50%);
        }

        .converter-card {
            width: 100%;
            max-width: 600px;
            background: rgba(20, 20, 20, 0.95);
            backdrop-filter: blur(20px);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 24px;
            overflow: hidden;
            box-shadow: 
                0 32px 64px -12px rgba(0, 0, 0, 0.25),
                inset 0 1px 0 rgba(255, 255, 255, 0.1);
        }

        .header {
            padding: 32px 32px 0;
            text-align: center;
            border-bottom: 1px solid rgba(255, 255, 255, 0.08);
            margin-bottom: 32px;
        }

        .header h1 {
            font-size: 28px;
            font-weight: 300;
            letter-spacing: -0.5px;
            color: #ffffff;
            margin-bottom: 8px;
        }

        .header p {
            font-size: 14px;
            color: rgba(255, 255, 255, 0.6);
            font-weight: 400;
            margin-bottom: 32px;
        }

        .content {
            padding: 0 32px 32px;
        }

        .error-message {
            background: rgba(239, 68, 68, 0.1);
            border: 1px solid rgba(239, 68, 68, 0.2);
            color: #fca5a5;
            padding: 16px;
            border-radius: 12px;
            margin-bottom: 24px;
            font-size: 14px;
            display: none;
        }

        .input-section {
            margin-bottom: 32px;
        }

        .input-group {
            margin-bottom: 24px;
        }

        .input-label {
            display: block;
            font-size: 13px;
            font-weight: 500;
            color: rgba(255, 255, 255, 0.8);
            margin-bottom: 8px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .number-input {
            width: 100%;
            background: rgba(0, 0, 0, 0.4);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 12px;
            padding: 16px 20px;
            color: #ffffff;
            font-size: 18px;
            font-weight: 300;
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            outline: none;
        }

        .number-input::placeholder {
            color: rgba(255, 255, 255, 0.4);
        }

        .number-input:focus {
            border-color: rgba(120, 119, 198, 0.5);
            background: rgba(0, 0, 0, 0.6);
            box-shadow: 0 0 0 3px rgba(120, 119, 198, 0.1);
        }

        .base-selectors {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
            margin-bottom: 32px;
        }

        .base-select {
            width: 100%;
            background: rgba(0, 0, 0, 0.4);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 12px;
            padding: 16px 20px;
            color: #ffffff;
            font-size: 16px;
            font-weight: 400;
            outline: none;
            cursor: pointer;
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
        }

        .base-select:focus {
            border-color: rgba(120, 119, 198, 0.5);
            background: rgba(0, 0, 0, 0.6);
        }

        .base-select option {
            background: #1a1a1a;
            color: #ffffff;
            padding: 8px;
        }

        .button-group {
            display: flex;
            gap: 12px;
            margin-bottom: 32px;
        }

        .btn {
            flex: 1;
            background: transparent;
            border: 1px solid rgba(255, 255, 255, 0.2);
            color: rgba(255, 255, 255, 0.9);
            padding: 16px 24px;
            border-radius: 12px;
            font-size: 14px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .btn-primary {
            background: linear-gradient(135deg, #7877c6, #5b5a9e);
            border-color: transparent;
            color: #ffffff;
        }

        .btn:hover {
            transform: translateY(-1px);
            border-color: rgba(255, 255, 255, 0.3);
        }

        .btn-primary:hover {
            transform: translateY(-1px);
            box-shadow: 0 8px 25px -8px rgba(120, 119, 198, 0.5);
        }

        .btn:active {
            transform: translateY(0);
        }

        .result-display {
            background: rgba(34, 197, 94, 0.1);
            border: 1px solid rgba(34, 197, 94, 0.2);
            border-radius: 12px;
            padding: 20px;
            margin-bottom: 32px;
            display: none;
        }

        .result-label {
            font-size: 13px;
            color: rgba(34, 197, 94, 0.8);
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin-bottom: 8px;
        }

        .result-value {
            font-size: 24px;
            font-weight: 300;
            color: #22c55e;
            font-family: 'SF Mono', Monaco, 'Cascadia Code', monospace;
        }

        .history-section {
            margin-top: 40px;
            padding-top: 32px;
            border-top: 1px solid rgba(255, 255, 255, 0.08);
        }

        .history-title {
            font-size: 18px;
            font-weight: 500;
            color: #ffffff;
            margin-bottom: 20px;
            text-align: center;
        }

        .history-table {
            width: 100%;
            background: rgba(255, 255, 255, 0.02);
            border: 1px solid rgba(255, 255, 255, 0.08);
            border-collapse: separate;
            border-spacing: 0;
            border-radius: 12px;
            overflow: hidden;
        }

        .history-table thead {
            background: rgba(255, 255, 255, 0.08);
        }

        .history-table th {
            padding: 16px 12px;
            font-size: 12px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            color: rgba(255, 255, 255, 0.9);
            text-align: left;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            background: rgba(255, 255, 255, 0.05);
        }

        .history-table td {
            padding: 16px 12px;
            font-size: 14px;
            color: rgba(255, 255, 255, 0.85);
            border-bottom: 1px solid rgba(255, 255, 255, 0.08);
            background: rgba(255, 255, 255, 0.02);
        }

        .history-table tr:hover td {
            background: rgba(255, 255, 255, 0.05);
            color: rgba(255, 255, 255, 0.95);
        }

        .history-table tr:last-child td {
            border-bottom: none;
        }

        .history-table tbody tr:nth-child(even) td {
            background: rgba(255, 255, 255, 0.03);
        }

        .history-table tbody tr:nth-child(even):hover td {
            background: rgba(255, 255, 255, 0.06);
        }

        .action-buttons {
            display: flex;
            gap: 8px;
            justify-content: center;
        }

        .action-btn {
            background: rgba(255, 255, 255, 0.05);
            border: 1px solid rgba(255, 255, 255, 0.15);
            color: rgba(255, 255, 255, 0.8);
            padding: 8px 14px;
            border-radius: 6px;
            font-size: 11px;
            cursor: pointer;
            transition: all 0.3s ease;
            text-transform: uppercase;
            letter-spacing: 0.3px;
            font-weight: 500;
        }

        .action-btn:hover {
            background: rgba(255, 255, 255, 0.1);
            border-color: rgba(255, 255, 255, 0.3);
            color: #ffffff;
            transform: translateY(-1px);
        }

        .empty-state {
            text-align: center;
            padding: 40px 20px;
            color: rgba(255, 255, 255, 0.5);
            font-size: 14px;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .app-container {
                padding: 16px;
                align-items: flex-start;
                padding-top: 40px;
            }

            .converter-card {
                max-width: none;
                border-radius: 20px;
            }

            .header {
                padding: 24px 24px 0;
                margin-bottom: 24px;
            }

            .header h1 {
                font-size: 24px;
            }

            .content {
                padding: 0 24px 24px;
            }

            .base-selectors {
                grid-template-columns: 1fr;
                gap: 16px;
            }

            .button-group {
                flex-direction: column;
            }

            .history-table {
                font-size: 12px;
            }

            .history-table th,
            .history-table td {
                padding: 12px 8px;
            }

            .history-table th:nth-child(1),
            .history-table td:nth-child(1) {
                display: none; /* Hide ID column on mobile */
            }

            .history-table th:nth-child(6),
            .history-table td:nth-child(6) {
                display: none; /* Hide date column on mobile */
            }
        }

        @media (max-width: 480px) {
            .app-container {
                padding: 12px;
                padding-top: 20px;
            }

            .header {
                padding: 20px 20px 0;
            }

            .content {
                padding: 0 20px 20px;
            }

            .header h1 {
                font-size: 22px;
            }

            .number-input {
                font-size: 16px; /* Prevent zoom on iOS */
            }
        }

        /* Dark scrollbar */
        ::-webkit-scrollbar {
            width: 8px;
        }

        ::-webkit-scrollbar-track {
            background: rgba(255, 255, 255, 0.05);
        }

        ::-webkit-scrollbar-thumb {
            background: rgba(255, 255, 255, 0.2);
            border-radius: 4px;
        }

        ::-webkit-scrollbar-thumb:hover {
            background: rgba(255, 255, 255, 0.3);
        }

        /* Subtle animations */
        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .show-result {
            display: block !important;
            animation: fadeIn 0.5s cubic-bezier(0.4, 0, 0.2, 1);
        }

        .show-error {
            display: block !important;
            animation: fadeIn 0.5s cubic-bezier(0.4, 0, 0.2, 1);
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="app-container">
            <div class="converter-card">
                <div class="header">
                    <h1>Conversor de Bases</h1>
                    <p>Asginacion 3</p>
                </div>
                
                <div class="content">
                    <asp:Label ID="lblError" runat="server" CssClass="error-message" Visible="false"></asp:Label>
                    
                    <div class="input-section">
                        <div class="input-group">
                            <label class="input-label" for="txtNumero">Número de Entrada</label>
                            <asp:TextBox ID="txtNumero" runat="server" CssClass="number-input" placeholder="Ingrese el número a convertir"></asp:TextBox>
                        </div>
                        
                        <div class="base-selectors">
                            <div class="input-group">
                                <label class="input-label" for="ddlBaseEntrada">Base Origen</label>
                                <asp:DropDownList ID="ddlBaseEntrada" runat="server" CssClass="base-select">
                                    <asp:ListItem Text="Binario (2)" Value="2"></asp:ListItem>
                                    <asp:ListItem Text="Octal (8)" Value="8"></asp:ListItem>
                                    <asp:ListItem Text="Decimal (10)" Value="10" Selected="True"></asp:ListItem>
                                    <asp:ListItem Text="Hexadecimal (16)" Value="16"></asp:ListItem>
                                </asp:DropDownList>
                            </div>
                            
                            <div class="input-group">
                                <label class="input-label" for="ddlBaseSalida">Base Destino</label>
                                <asp:DropDownList ID="ddlBaseSalida" runat="server" CssClass="base-select">
                                    <asp:ListItem Text="Binario (2)" Value="2"></asp:ListItem>
                                    <asp:ListItem Text="Octal (8)" Value="8"></asp:ListItem>
                                    <asp:ListItem Text="Decimal (10)" Value="10"></asp:ListItem>
                                    <asp:ListItem Text="Hexadecimal (16)" Value="16" Selected="True"></asp:ListItem>
                                </asp:DropDownList>
                            </div>
                        </div>
                        
                        <div class="button-group">
                            <asp:Button ID="btnConvertir" runat="server" Text="Convertir" CssClass="btn btn-primary" OnClick="btnConvertir_Click" />
                            <asp:Button ID="btnLimpiar" runat="server" Text="Limpiar" CssClass="btn" OnClick="btnLimpiar_Click" />
                        </div>
                        
                        <asp:Panel ID="pnlResultado" runat="server" CssClass="result-display" Visible="false">
                            <div class="result-label">Resultado</div>
                            <asp:Label ID="lblResultado" runat="server" CssClass="result-value"></asp:Label>
                        </asp:Panel>
                    </div>
                    
                    <div class="history-section">
                        <h3 class="history-title">Historial de Conversiones</h3>
                        <asp:GridView ID="gvConversiones" runat="server" 
                            AutoGenerateColumns="false" 
                            CssClass="history-table"
                            OnRowEditing="gvConversiones_RowEditing" 
                            OnRowCancelingEdit="gvConversiones_RowCancelingEdit" 
                            OnRowUpdating="gvConversiones_RowUpdating" 
                            OnRowDeleting="gvConversiones_RowDeleting" 
                            DataKeyNames="ID"
                            EmptyDataText="<div class='empty-state'>No hay conversiones aún. Comience convirtiendo su primer número.</div>">
                            <Columns>
                                <asp:BoundField DataField="ID" HeaderText="ID" ReadOnly="true" />
                                <asp:BoundField DataField="NumeroIngresado" HeaderText="Entrada" />
                                <asp:BoundField DataField="BaseEntrada" HeaderText="De" />
                                <asp:BoundField DataField="BaseSalida" HeaderText="A" />
                                <asp:BoundField DataField="Resultado" HeaderText="Resultado" />
                                <asp:BoundField DataField="FechaConversion" HeaderText="Fecha" DataFormatString="{0:dd MMM, HH:mm}" />
                                <asp:TemplateField HeaderText="Acciones">
                                    <ItemTemplate>
                                        <div class="action-buttons">
                                            <asp:Button runat="server" CommandName="Edit" Text="Editar" CssClass="action-btn" />
                                            <asp:Button runat="server" CommandName="Delete" Text="Eliminar" CssClass="action-btn" />
                                        </div>
                                    </ItemTemplate>
                                    <EditItemTemplate>
                                        <div class="action-buttons">
                                            <asp:Button runat="server" CommandName="Update" Text="Guardar" CssClass="action-btn" />
                                            <asp:Button runat="server" CommandName="Cancel" Text="Cancelar" CssClass="action-btn" />
                                        </div>
                                    </EditItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                        </asp:GridView>
                    </div>
                </div>
            </div>
        </div>
    </form>

    <script type="text/javascript">
        document.addEventListener('DOMContentLoaded', function () {
            // Enhanced focus effects
            const inputs = document.querySelectorAll('.number-input, .base-select');
            inputs.forEach(input => {
                input.addEventListener('focus', function () {
                    this.style.transform = 'translateY(-1px)';
                });
                input.addEventListener('blur', function () {
                    this.style.transform = 'translateY(0)';
                });
            });

            // Auto-uppercase for hex inputs
            const numberInput = document.querySelector('.number-input');
            if (numberInput) {
                numberInput.addEventListener('input', function () {
                    const fromBase = document.querySelector('[id$="ddlBaseEntrada"]');
                    if (fromBase && fromBase.value === '16') {
                        this.value = this.value.toUpperCase();
                    }
                });
            }

            // Keyboard shortcuts
            document.addEventListener('keydown', function (e) {
                if (e.ctrlKey || e.metaKey) {
                    if (e.key === 'Enter') {
                        e.preventDefault();
                        document.querySelector('[id$="btnConvertir"]')?.click();
                    }
                }
            });
        });
    </script>
</body>
</html>