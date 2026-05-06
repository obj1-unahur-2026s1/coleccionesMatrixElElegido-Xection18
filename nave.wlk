import personajes.*
object nave {
    const pasajeros = [neo, morfeo, trinity]

    method subirPasajeros(unPasajero) {
        pasajeros.add(unPasajero)
    }

    method bajarPasajeros(unPasajero) {
        pasajeros.remove(unPasajero)
    }

    method cantidadDePasajeros() {
        return pasajeros.size()
    }

    method pasajeroDeMayorVitalidad() {
      return pasajeros.max({pasajero => pasajero.vitalidad()})
    }

    method estaEquilibrada() {
        return self.pasajeroDeMayorVitalidad().vitalidad() <= self.pasajeroDeMenorVitalidad().vitalidad()
    }

    method pasajerosDeMenorVitalidad() {
      return pasajeros.min({pasajero => pasajero.vitalidad()})
    }

    method ElElegidoEstaEnLaNave() {
      return pasajeros.any({pasajero => pasajero.esElegido()})
    }

    method chocarNave() {
        pasajeros.forEach({pasajero => pasajero.saltar(); pasajero.bajarPasajeros(pasajero)})
    }

    method acelerar() {
      self.pasajerosNoElegidos().forEarch({pasajero => pasajeros.saltar()})
    }

    method pasajerosNoElegidos() {
        return pasajeros.filter({pasajero => not pasajero.esElegido()}) // [morfeo,trinity]
    }

    //////////////////////////////////////

    method pasajerosValiosos() {
      return pasajeros.filter({pasajero => pasajero.vitalidad() > 5})
    }

    method hayPasajeroAlHorno() {
        return pasajeros.any({pasajero => pasajero.vitalidad() == 0})
      }

    method todosPuedenEnfrentarAgente() {
      return pasajeros.all({pasajero => pasajero.vitalidad() > 2})
    }

    method vitalidadPromedio() {
        return pasajeros.sum({pasajero => pasajero.vitalidad()}) / self.cantidadDePasajeros()
    }

    method cantidadConVitalidadPar() {
        return pasajeros.count({pasajero => pasajero.vitalidad().even()})
    }

    method realizarSimulacro() {
        pasajeros.forEach({pasajero => pasajero.saltar(); pasajero.saltar(); pasajero.saltar()})
    }
    
    method vitalidades() {
      return pasajeros.map({pasajero => pasajero.vitalidad()})
    }

    method ordenarPasajerosDeMenorAMayor() {
        pasajeros.sortBy({pasajero1, pasajero2 => pasajero1.vitalidad() > pasajero2.vitalidad()})
    }

    method elegirPasajeroAlAzar() {
      return pasajeros.anyOne()
    }

    method cantidadDePasajerosElegidos() {
        pasajeros.count({pasajero => pasajero.esElegido()})
    }

    method potenciaVital() {
      return pasajeros.fold(1, {acumulador, pasajero => pasajero.vitalidad() * acumulador})
    }
}