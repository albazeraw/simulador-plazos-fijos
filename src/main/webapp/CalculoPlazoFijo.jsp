<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Calculo de plazo fijo</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
	rel="stylesheet">
</head>
<body>
	<div class="container mt-4">
		<diV class="row">
			<div class="col-md-8 col-lg-6 mx-auto">
				<form action="ServletCalcular" method="post" class="text-center">
					<h1>Calculadora de plazo fijo</h1>
					<div>
						Ingrese la TNA de los ultimos 3 años <br> <br> <label
							for="BP" class="form-label">Banco provincia</label> <input
							type="number" class="form-control" min="0" step="any"
							placeholder="Ingrese el TNA% de hace 3 años" id="txtTnaProv1"
							name="txtTnaProv1" required> <input type="number"
							class="form-control" min="0" step="any"
							placeholder="Ingrese el TNA% de hace 2 años" id="txtTnaProv2"
							name="txtTnaProv2" required> <input type="number"
							class="form-control" min="0" step="any" placeholder="Ingrese el TNA% actual"
							id="txtTnaProv3" name="txtTnaProv3" required>
					</div>
					<br>
					<div>
						<label for="BNA" class="form-label">Banco Nacion</label> <input
							type="number" class="form-control" min="0" step="any" id="txtTnaBna1"
							placeholder="Ingrese el TNA% de hace 3 años" name="txtTnaBna1" required>
						<input type="number" class="form-control" min="0" step="any" id="txtTnaBna2"
							placeholder="Ingrese el TNA% de hace 2 años" name="txtTnaBna2" required>
						<input type="number" class="form-control" min="0" step="any" id="txtTnaBna3"
							placeholder="Ingrese el TNA% actual" name="txtTnaBna3" required>
					</div>
					<br>
					<div>
						<label for="BH" class="form-label">Banco Hipotecario</label> <input
							type="number" class="form-control" min="0" step="any" id="txtTnaBh1"
							placeholder="Ingrese el TNA% de hace 3 años" name="txtTnaBh1" required>
						<input type="number" class="form-control" min="0" step="any" id="txtTnaBh2"
							placeholder="Ingrese el TNA% de hace 2 años" name="txtTnaBh2" required>
						<input type="number" class="form-control" min="0" step="any" id="txtTnaBh3"
							placeholder="Ingrese el TNA% actual" name="txtTnaBh3" required>
					</div>
					<br>
					<div>
						<label for="MontoInvertir" class="form-label">Ingrese el
							monto a invertir</label>
						<div class="input-group">
							<span class="input-group-text">$</span> <input type="number"
								class="form-control" id="txtMonto" name="txtMonto"
								placeholder="" min="0.01" step="0.01" required>
						</div>
					</div>
					<br>
					<div class="mt-4 text-center">
						<input type="submit" class="btn btn-primary" value="Calcular"
							name="btnCalculo">
					</div>
				</form>
			</div>
		</div>
	</div>
</body>
</html>