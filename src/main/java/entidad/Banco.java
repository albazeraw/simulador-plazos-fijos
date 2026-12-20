package entidad;

public class Banco {
	private String nombre;
	private double rendimientoAnual;
	private double rendimientoTrimestral;
	private double rendimientoMensual;
	private double reinversionMensual;
	private double reinversionTrimestral;
	private double monto;
	private double TNA1;
	private double TNA2;
	private double TNA3;
	private double promedio;
	
	public double getReinversionMensual() {
		return reinversionMensual;
	}
	public void setReinversionMensual(double reinversionMensual) {
		this.reinversionMensual = reinversionMensual;
	}
	public double getReinversionTrimestral() {
		return reinversionTrimestral;
	}
	public void setReinversionTrimestral(double reinversionTrimestral) {
		this.reinversionTrimestral = reinversionTrimestral;
	}
	
	public Banco() {
		
	}
	public Banco(String nombre,double TNA1,double TNA2,double TNA3,Double monto) {
		this.nombre=nombre;
		this.TNA1=TNA1;
		this.TNA2=TNA2;
		this.TNA3=TNA3;
		this.monto=monto;
		CalcularPromedio();
		CalcularRendimientos();
		CalcularReinversion();
		System.out.println(this.nombre +" "+ this.TNA1+" "+this.TNA2+" "+this.TNA3+" "+ this.monto);
	}
	public String getNombre() {
		return nombre;
	}
	public double getMonto() {
		return monto;
	}
	public void setMonto(double monto) {
		this.monto = monto;
	}
	public void setNombre(String nombre) {
		this.nombre = nombre;
	}
	public double getRendmientoAnual() {
		return rendimientoAnual;
	}
	public void setRendmientoAnual(double rendmientoAnual) {
		this.rendimientoAnual = rendmientoAnual;
	}
	public double getRendimientoTrimestral() {
		return rendimientoTrimestral;
	}
	public void setRendimientoTrimestral(double rendimientoTrimestral) {
		this.rendimientoTrimestral = rendimientoTrimestral;
	}
	public double getRendimientoMensual() {
		return rendimientoMensual;
	}
	public void setRendimientoMensual(double rendimientoMensual) {
		this.rendimientoMensual = rendimientoMensual;
	}
	@Override
	public String toString() {
		return "Banco [nombre=" + nombre + ", rendmientoAnual=" + rendimientoAnual + ", rendimientoTrimestral="
				+ rendimientoTrimestral + ", rendimientoMensual=" + rendimientoMensual + "]";
	}

	public void CalcularRendimientos() {
		rendimientoAnual=(monto*(promedio/100))+monto;
		rendimientoMensual=(monto*((promedio/12)/100))+monto;
		rendimientoTrimestral=(monto*((promedio/4)/100))+monto;
		
	}
	public double getRendimientoAnual() {
		return rendimientoAnual;
	}
	public void setRendimientoAnual(double rendimientoAnual) {
		this.rendimientoAnual = rendimientoAnual;
	}
	public double getTNA1() {
		return TNA1;
	}
	public void setTNA1(double tNA1) {
		TNA1 = tNA1;
	}
	public double getTNA2() {
		return TNA2;
	}
	public void setTNA2(double tNA2) {
		TNA2 = tNA2;
	}
	public double getTNA3() {
		return TNA3;
	}
	public void setTNA3(double tNA3) {
		TNA3 = tNA3;
	}
	public double getPromedio() {
		return promedio;
	}
	public void setPromedio(double promedio) {
		this.promedio = promedio;
	}
	public void CalcularPromedio() {
		double sum=TNA1+TNA2+TNA3;
		this.promedio=sum/3;
	}
	public void CalcularReinversion() {
		reinversionMensual=monto;
		for(int x = 0; x < 12; x++) {
		    reinversionMensual += (reinversionMensual* ((promedio / 12) / 100));
		}
		reinversionTrimestral=monto;
		for(int x=0;x<4;x++) {
			
			reinversionTrimestral += (reinversionTrimestral * ((promedio / 4) / 100));
		}
	}


}
