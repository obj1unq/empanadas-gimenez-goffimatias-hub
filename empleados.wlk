object gimenez {
    var fondoParaSueldos = 300000

    method pagarSueldo(empleado) {
        empleado.cobrar()
        fondoParaSueldos = fondoParaSueldos - empleado.sueldo()
    }

    method fondo() {
        return fondoParaSueldos
    }
}

object galvan {
    var saldo = 0
    var sueldo = 15000

    method sueldo() {
        return sueldo
    }

    method cobrar() {
        saldo += sueldo
    }

    method cambiarSueldo(nuevoSueldo) {
        sueldo = nuevoSueldo
    }

    method deuda() {
        return 0.min(saldo).abs()
    }

    method dinero() {
        return 0.max(saldo)
    }

    method gastar(cantidad) {
        saldo -= cantidad
    }
}

object baigorria {
    var sueldo = 0
    var empanadasVendidas = 0

    method sueldo() {
        return sueldo
    }

    method calcularSueldo() {
        return empanadasVendidas * 15
    }

    method cobrar() 
    {
        sueldo = self.calcularSueldo()
        empanadasVendidas = 0
    }

    method vender(cantidad) {
      empanadasVendidas = empanadasVendidas + cantidad
    }    

    method empanadasVendidas() {
        return empanadasVendidas
    }
}