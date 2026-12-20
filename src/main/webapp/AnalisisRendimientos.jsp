<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="entidad.Banco" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Rendimientos</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">
</head>
<body class="bg-light">
    <%
        ArrayList<Banco> lbancos = (ArrayList<Banco>) request.getAttribute("lbancos");
    %>

    <div class="container-fluid mt-4">
        <div class="card shadow-sm p-4 bg-white">
            <h4 class="mb-3">Análisis comparativo de inversión anual</h4>

            <% if (lbancos == null || lbancos.isEmpty()) { %>
                <p class="mb-0">Ingresá las tasas y el monto en el formulario para ver los resultados.</p>
            <% } else {
                double capitalInicial = lbancos.get(0).getMonto();
                double mejorPromedio = lbancos.get(0).getPromedio();
                double mejorMontoFinal = Double.NEGATIVE_INFINITY;
                String mejorBanco = "";
                String mejorModalidad = "";

                for (Banco b : lbancos) {
                    mejorPromedio = Math.max(mejorPromedio, b.getPromedio());

                    if (b.getReinversionMensual() > mejorMontoFinal) {
                        mejorMontoFinal = b.getReinversionMensual();
                        mejorBanco = b.getNombre();
                        mejorModalidad = "Mensual";
                    }

                    if (b.getReinversionTrimestral() > mejorMontoFinal) {
                        mejorMontoFinal = b.getReinversionTrimestral();
                        mejorBanco = b.getNombre();
                        mejorModalidad = "Trimestral";
                    }

                    if (b.getRendimientoAnual() > mejorMontoFinal) {
                        mejorMontoFinal = b.getRendimientoAnual();
                        mejorBanco = b.getNombre();
                        mejorModalidad = "Anual";
                    }
                }
            %>

                <p class="text-muted">
                    Ganancias al cabo de un año, calculadas con la TNA promedio
                    de los últimos tres años de cada banco.
                </p>

                <div class="table-responsive">
                    <table class="table table-striped table-bordered">
                        <thead>
                            <tr>
                                <th scope="col">Banco</th>
                                <th scope="col">Mensual (12 períodos)</th>
                                <th scope="col">Trimestral (4 períodos)</th>
                                <th scope="col">Anual (1 período)</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% for (Banco b : lbancos) { %>
                                <tr>
                                    <td><%= b.getNombre() %></td>
                                    <td>$<%= String.format("%.2f", b.getReinversionMensual() - b.getMonto()) %></td>
                                    <td>$<%= String.format("%.2f", b.getReinversionTrimestral() - b.getMonto()) %></td>
                                    <td>$<%= String.format("%.2f", b.getRendimientoAnual() - b.getMonto()) %></td>
                                </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>

                <h4 class="mb-3">Resultado del análisis</h4>

                <div class="p-3 bg-light border rounded mb-3">
                    <h5 class="mb-2">
                        Banco recomendado: <strong><%= mejorBanco %></strong>
                    </h5>
                    <h5 class="mb-2">
                        Modalidad más rentable: <strong><%= mejorModalidad %></strong>
                    </h5>
                    <p class="mb-0">
                        Mejor TNA promedio: <strong><%= String.format("%.2f", mejorPromedio) %>%</strong>
                    </p>
                </div>

                <div class="row g-3">
                    <div class="col-md-4">
                        <div class="border rounded p-3 h-100">
                            <p class="mb-2 text-muted">Capital inicial</p>
                            <h5 class="mb-0">$<%= String.format("%.2f", capitalInicial) %></h5>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="border rounded p-3 h-100">
                            <p class="mb-2 text-muted">Ganancia total</p>
                            <h5 class="mb-0 text-success">
                                $<%= String.format("%.2f", mejorMontoFinal - capitalInicial) %>
                            </h5>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="border rounded p-3 h-100">
                            <p class="mb-2 text-muted">Monto final</p>
                            <h5 class="mb-0">$<%= String.format("%.2f", mejorMontoFinal) %></h5>
                        </div>
                    </div>
                </div>

            <% } %>
        </div>
    </div>
</body>
</html>